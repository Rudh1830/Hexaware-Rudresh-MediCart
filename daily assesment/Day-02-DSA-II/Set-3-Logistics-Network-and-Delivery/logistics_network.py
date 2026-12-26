"""Day 2 - Set 3: Logistics Network and Delivery Windows
Covers: BST of Hub Codes + height, Hash Map parcel double-scan detection,
10-hub Adjacency List (BFS fewest hops, DFS reachability), Sliding Window, Palindrome Two Pointers.
"""

from collections import deque


class HubNode:
    def __init__(self, code):
        self.code = code
        self.left = None
        self.right = None


class HubBST:
    def __init__(self):
        self.root = None

    def insert(self, code):
        if not self.root:
            self.root = HubNode(code)
            return
        cur = self.root
        while True:
            if code < cur.code:
                if not cur.left:
                    cur.left = HubNode(code)
                    return
                cur = cur.left
            elif code > cur.code:
                if not cur.right:
                    cur.right = HubNode(code)
                    return
                cur = cur.right
            else:
                return

    def height(self, node=None, start=True):
        if start:
            node = self.root
        if not node:
            return 0
        return 1 + max(self.height(node.left, False), self.height(node.right, False))


def detect_duplicate_scans(scans):
    seen = set()
    dups = []
    for parcel_id, hub in scans:
        key = (parcel_id, hub)
        if key in seen:
            dups.append(key)
        else:
            seen.add(key)
    return dups


def bfs_fewest_hops(graph, start, end):
    q = deque([(start, [start])])
    visited = {start}
    while q:
        u, path = q.popleft()
        if u == end:
            return path
        for v in graph.get(u, []):
            if v not in visited:
                visited.add(v)
                q.append((v, path + [v]))
    return None


def dfs_reachable(graph, start):
    visited = set()

    def dfs(u):
        visited.add(u)
        for v in graph.get(u, []):
            if v not in visited:
                dfs(v)

    dfs(start)
    return sorted(visited)


def max_4hr_average(hourly_counts):
    k = 4
    cur = sum(hourly_counts[:k])
    best, best_idx = cur, 0
    for i in range(k, len(hourly_counts)):
        cur += hourly_counts[i] - hourly_counts[i - k]
        if cur > best:
            best, best_idx = cur, i - k + 1
    return best_idx, best / k


def is_route_palindrome(route):
    cleaned = [ch.lower() for ch in route if ch.isalnum()]
    l, r = 0, len(cleaned) - 1
    while l < r:
        if cleaned[l] != cleaned[r]:
            return False
        l += 1
        r -= 1
    return True


if __name__ == "__main__":
    hubs = ["DEL", "BOM", "BLR", "MAA", "HYD", "CCU", "PNQ", "AMD", "JAI", "COK"]
    bst = HubBST()
    for h in hubs:
        bst.insert(h)
    print(f"[Task 1] Hub BST height (balanced order): {bst.height()}")

    scans = [("P1", "DEL"), ("P2", "BOM"), ("P1", "DEL"), ("P1", "BLR")]
    print(f"[Task 2] Duplicate parcel scans: {detect_duplicate_scans(scans)}")

    network = {
        "DEL": ["JAI", "AMD", "CCU"],
        "JAI": ["DEL", "AMD"],
        "AMD": ["DEL", "JAI", "BOM"],
        "BOM": ["AMD", "PNQ", "BLR"],
        "PNQ": ["BOM", "HYD"],
        "HYD": ["PNQ", "BLR", "MAA"],
        "BLR": ["BOM", "HYD", "MAA", "COK"],
        "MAA": ["HYD", "BLR", "COK"],
        "CCU": ["DEL", "HYD"],
        "COK": ["BLR", "MAA"],
    }
    print(f"[Task 3] Fewest hops DEL->COK: {bfs_fewest_hops(network, 'DEL', 'COK')}")
    print(f"[Task 3] Reachable from DEL (DFS): {dfs_reachable(network, 'DEL')}")

    hourly = [45, 60, 80, 120, 150, 140, 130, 110, 95, 70, 55, 40]
    idx, avg = max_4hr_average(hourly)
    print(f"[Task 4] Highest 4-hr window starts at hour {idx}, avg={avg:.2f}")

    route = "DEL - BOM - BLR - BOM - DEL"
    print(f"[Task 5] Is '{route}' palindrome? {is_route_palindrome(route)}")

