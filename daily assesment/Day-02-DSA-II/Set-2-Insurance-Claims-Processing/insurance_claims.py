"""Day 2 - Set 2: Insurance Claims Processing
Covers: BST of Claim IDs, Near-duplicate detection via Hashing, Approval Graph
(BFS shortest path & DFS cycle detection), Sliding Window, Two-Pointer Merge.
"""

from collections import deque


class Node:
    def __init__(self, claim_id):
        self.val = claim_id
        self.left = None
        self.right = None


class ClaimBST:
    def __init__(self):
        self.root = None

    def insert(self, claim_id):
        if not self.root:
            self.root = Node(claim_id)
            return
        cur = self.root
        while True:
            if claim_id < cur.val:
                if not cur.left:
                    cur.left = Node(claim_id)
                    return
                cur = cur.left
            elif claim_id > cur.val:
                if not cur.right:
                    cur.right = Node(claim_id)
                    return
                cur = cur.right
            else:
                return

    def inorder(self, n=None, start=True, out=None):
        if start:
            n, out = self.root, []
        if n:
            self.inorder(n.left, False, out)
            out.append(n.val)
            self.inorder(n.right, False, out)
        return out


def find_duplicate_claims(claims):
    seen = {}
    dups = []
    for c in claims:
        key = ("".join(c["policy"].lower().split()), c["date"].strip())
        if key in seen:
            dups.append((seen[key], c["id"]))
        else:
            seen[key] = c["id"]
    return dups


def shortest_path_bfs(graph, start, goal):
    q = deque([(start, [start])])
    visited = {start}
    while q:
        node, path = q.popleft()
        if node == goal:
            return path
        for nxt in graph.get(node, []):
            if nxt not in visited:
                visited.add(nxt)
                q.append((nxt, path + [nxt]))
    return None


def has_cycle_dfs(graph):
    state = {}  # 0=unvisited, 1=visiting, 2=done

    def dfs(u):
        state[u] = 1
        for v in graph.get(u, []):
            if state.get(v, 0) == 1:
                return True
            if state.get(v, 0) == 0 and dfs(v):
                return True
        state[u] = 2
        return False

    return any(dfs(u) for u in graph if state.get(u, 0) == 0)


def longest_high_claim_run(daily_claims, threshold=100):
    best = cur = 0
    for c in daily_claims:
        if c > threshold:
            cur += 1
            best = max(best, cur)
        else:
            cur = 0
    return best


def merge_sorted_claims(a, b):
    i = j = 0
    merged = []
    while i < len(a) and j < len(b):
        if a[i] <= b[j]:
            merged.append(a[i])
            i += 1
        else:
            merged.append(b[j])
            j += 1
    merged.extend(a[i:])
    merged.extend(b[j:])
    return merged


if __name__ == "__main__":
    bst = ClaimBST()
    for cid in [502, 201, 750, 110, 340, 620]:
        bst.insert(cid)
    print(f"[Task 1] Claim BST inorder (sorted): {bst.inorder()}")

    claims = [
        {"id": "C1", "policy": "POL 101", "date": "2026-10-01"},
        {"id": "C2", "policy": "pol101", "date": "2026-10-01"},
        {"id": "C3", "policy": "POL 202", "date": "2026-10-02"},
    ]
    print(f"[Task 2] Duplicate/near-duplicate claims: {find_duplicate_claims(claims)}")

    stages = {
        "registration": ["assessment"],
        "assessment": ["surveyor"],
        "surveyor": ["settlement"],
        "settlement": [],
    }
    print(f"[Task 3] Shortest path: {shortest_path_bfs(stages, 'registration', 'settlement')} | Has loop: {has_cycle_dfs(stages)}")

    daily = [80, 120, 145, 130, 95, 110, 160, 180, 200, 90]
    print(f"[Task 4] Longest consecutive days > 100 claims: {longest_high_claim_run(daily)}")

    print(f"[Task 5] Merged claims: {merge_sorted_claims([101, 105, 120], [102, 105, 115, 130])}")

