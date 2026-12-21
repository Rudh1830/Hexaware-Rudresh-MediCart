"""Day 2 - Set 1: E-Commerce Catalogue and Traffic Analysis
Covers: BST (15 categories + traversals), Hash Table with Chaining vs dict (100k SKUs),
Microservice Dependency Graph (BFS/DFS + Cycle Detection), Sliding Window, Two Pointers.
"""

from collections import deque
import time


class BSTNode:
    def __init__(self, key):
        self.key = key
        self.left = None
        self.right = None


class CategoryBST:
    def __init__(self):
        self.root = None

    def insert(self, key):
        if self.root is None:
            self.root = BSTNode(key)
            return
        cur = self.root
        while True:
            if key < cur.key:
                if cur.left is None:
                    cur.left = BSTNode(key)
                    return
                cur = cur.left
            elif key > cur.key:
                if cur.right is None:
                    cur.right = BSTNode(key)
                    return
                cur = cur.right
            else:
                return

    def search(self, key):
        cur = self.root
        while cur:
            if key == cur.key:
                return True
            cur = cur.left if key < cur.key else cur.right
        return False

    def inorder(self, node=None, start=True, out=None):
        if start:
            node, out = self.root, []
        if node:
            self.inorder(node.left, False, out)
            out.append(node.key)
            self.inorder(node.right, False, out)
        return out

    def preorder(self, node=None, start=True, out=None):
        if start:
            node, out = self.root, []
        if node:
            out.append(node.key)
            self.preorder(node.left, False, out)
            self.preorder(node.right, False, out)
        return out

    def postorder(self, node=None, start=True, out=None):
        if start:
            node, out = self.root, []
        if node:
            self.postorder(node.left, False, out)
            self.postorder(node.right, False, out)
            out.append(node.key)
        return out


class ChainedHashTable:
    def __init__(self, capacity=8):
        self.capacity = capacity
        self.buckets = [[] for _ in range(capacity)]

    def _hash(self, key):
        return sum(ord(ch) for ch in key) % self.capacity

    def put(self, key, value):
        idx = self._hash(key)
        bucket = self.buckets[idx]
        for i, (k, _) in enumerate(bucket):
            if k == key:
                bucket[i] = (key, value)
                return idx
        bucket.append((key, value))
        return idx

    def get(self, key):
        idx = self._hash(key)
        for k, v in self.buckets[idx]:
            if k == key:
                return v
        return None


def detect_cycle_and_order(graph):
    """Returns (has_cycle, deployment_order_using_kahn_bfs)."""
    indeg = {u: 0 for u in graph}
    for u, nbrs in graph.items():
        for v in nbrs:
            indeg[v] = indeg.get(v, 0) + 1
    q = deque([u for u, d in indeg.items() if d == 0])
    order = []
    while q:
        u = q.popleft()
        order.append(u)
        for v in graph.get(u, []):
            indeg[v] -= 1
            if indeg[v] == 0:
                q.append(v)
    return len(order) != len(indeg), order


def busiest_3hr_window(rpm_24h):
    win = 3
    cur = sum(rpm_24h[:win])
    best, best_start = cur, 0
    for i in range(win, len(rpm_24h)):
        cur += rpm_24h[i] - rpm_24h[i - win]
        if cur > best:
            best, best_start = cur, i - win + 1
    return best_start, best_start + win - 1, best


def pairs_for_gift_card(sorted_prices, target):
    l, r = 0, len(sorted_prices) - 1
    pairs = []
    while l < r:
        s = sorted_prices[l] + sorted_prices[r]
        if s == target:
            pairs.append((sorted_prices[l], sorted_prices[r]))
            l += 1
            r -= 1
        elif s < target:
            l += 1
        else:
            r -= 1
    return pairs


if __name__ == "__main__":
    categories = [
        "Medicines", "Ayurveda", "Vitamins", "Skincare", "BabyCare",
        "Fitness", "Devices", "Diagnostics", "Diabetes", "HeartCare",
        "FirstAid", "Dental", "Vision", "HairCare", "Wellness",
    ]
    bst = CategoryBST()
    for c in categories:
        bst.insert(c)
    print(f"[Task 1] BST search 'Devices': {bst.search('Devices')} | Inorder sample: {bst.inorder()[:5]}")

    ht = ChainedHashTable(capacity=8)
    i1 = ht.put("SKU10", "Paracetamol")
    i2 = ht.put("SKU01", "Vitamin C")  # same ASCII sum mod 8 -> collision
    print(f"[Task 2] Chaining buckets: SKU10->{i1}, SKU01->{i2} | bucket[{i1}]={ht.buckets[i1]}")

    sku_map = {f"SKU{i:06d}": i for i in range(100000)}
    t0 = time.perf_counter()
    _ = sku_map.get("SKU099999")
    print(f"[Task 2] Built-in dict lookup in 100k SKUs: {(time.perf_counter() - t0) * 1e6:.2f} us")

    deps = {
        "inventory": ["pricing"],
        "pricing": ["cart"],
        "cart": ["checkout"],
        "checkout": ["payment"],
        "payment": [],
    }
    has_cycle, order = detect_cycle_and_order(deps)
    print(f"[Task 3] Has cycle: {has_cycle} | Deploy order: {order}")

    rpm = [120, 110, 90, 80, 75, 85, 140, 220, 310, 400, 380, 350,
           330, 360, 410, 480, 520, 490, 430, 390, 300, 240, 180, 150]
    s, e, total = busiest_3hr_window(rpm)
    print(f"[Task 4] Busiest 3-hour window: hours {s}-{e} (total={total})")

    prices = [100, 200, 250, 300, 400, 500, 600, 750]
    print(f"[Task 5] Pairs summing to 1000: {pairs_for_gift_card(prices, 1000)}")

