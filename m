Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796254067;
	b=KqyXjVGw0VD91O2pttApjcIG3AIIh+1Z4CwRE2KxYOn/72mjcbsCOfuVY0uzLUB3kyTp
	 6W8Fv5DRAB2iBongq5KK+uxpqE8b6RScHAcJDDwxFAc28uvdGDbW+Jp6cGTFQZ+Pkd8bl
	 WOnIG0WjM+HHHTDuBWxw6hdAuybmB5zEH8raMgj0lu1RzSnAkKyllNHQaqnKgS7DWmtVw
	 3GRA1px7JfqPYl41wm0+dqqJjzkdxNWGq3M+pjjBHjAdEwzpMPPF3gmCUpiZiRvhYGGsY
	 e9JTWw4qmzwDnNBj4QtzoCj4ITmVMSvINkOKHcKS8APjgIMLkht5FgLYiiem3m9pfhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254067;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nHAKtMeAmGQFvSlqM8NkptfX48uJoeqWk16DmUbUOFU=;
	b=3uuARWZ176XdjJoByBpNhNs6HzcIy+NQfREUIA8AoJRH5Jj5c1kXVbR1Rb4urBWrAGrL
	 qt7SsFKxQxXrp/u6jB7SY5yN0CNWPIZ97uMJqjcswsylvPCNcdSukC4w9Dg76cjyIq46+
	 aLHpdiuOGJSWrZFBarpqM4tNO10RHuDpqhGR1mh7H7EpokHZco6zSzQBl50oPVQy+JeNA
	 fqJj7ytw7DKSPR8UJNW4rlVvOCRfpkU/TInIDGxJGpzb95DvOWSCdO0lGnEAkxeG7Nrl1
	 kZ9OArxlgcmskzK3MkGJKh+3eyd7T9zzl09RpNpv5T2/uscfLcdmtZxyRmjAW6KBXFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0dPo21w0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7480606A322;
	Wed,  2 Dec 2026 23:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0dPo21w0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BC541F00893;
	Wed,  2 Dec 2026 23:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796254066;
	bh=nHAKtMeAmGQFvSlqM8NkptfX48uJoeqWk16DmUbUOFU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=0dPo21w0Bjhtn2IMi7x61TP2G7CKZgkP9vhsQNdxW+7YS23Jktrfr9XViCskxIGUH
	 2vs3iNWCq5VOPOQRymdlfNF21hRsX+64aQ/KDBpToragdeAba3nQG//ui5ZmplmE+p
	 C8XT3UUeWuKb12twpcp5jLITvJM0ouBpPojpJkKU=
Date: Wed, 2 Dec 2026 15:27:44 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Kairui Song <ryncsn@gmail.com>
Cc: Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, Johannes Weiner
 <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, Qi Zheng
 <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, Chris Li
 <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, Nico Pache
 <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, Michal Hocko
 <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Shakeel
 Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Vlastimil
 Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Nhat
 Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, Zi Yan
 <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Ryan Roberts <ryan.roberts@arm.com>, Dev
 Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, Hugh Dickins
 <hughd@google.com>, SJ Park <sj@kernel.org>, David Rientjes
 <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, Vernon Yang
 <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, Tal Zussman
 <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh
 <ehab.ababneh@intel.com>, Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, Lian
 Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, Kunwu
 Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, Maxim Muzafarov
 <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>,
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
 damon@lists.linux.dev, linux-doc@vger.kernel.org, Ridong Chen
 <ridong.chen@linux.dev>
Subject: Re: [PATCH v7 00/19] mm/mglru: frequency guided promotion
 (MGLRU-FG) and flag cleanup
Message-Id: <20261202152744.180bf9f8e34d55a88868f3be@linux-foundation.org>
In-Reply-To: <aw-9rUJdAUxHUOG1@KASONG-MC4>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
	<20261201192218.3cbb143406a2744a33e555ec@linux-foundation.org>
	<aw-9rUJdAUxHUOG1@KASONG-MC4>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 3 Dec 2026 01:25:14 +0800 Kairui Song <ryncsn@gmail.com> wrote:

> On Tue, Dec 01, 2026 at 07:22:18PM +0800, Andrew Morton wrote:
> > On Wed, 02 Dec 2026 04:18:40 +0800 Kairui Song <kasong@tencent.com> wrote:
> > 
> > > This series implements MGLRU-FG following the idea proposed at LSF/MM/BPF
> > > this year [1], based on current mm-new. Depending on the workload, it
> > > improves the performance or reduces IO by roughly 10% to over 50%,
> > > fixes multiple long-standing issues with MGLRU metrics, and drops one
> > > page flag.
> > > 
> > 
> > I gave this a 2-hour workout on 64 vCPU QEMU.  Everything checks out. 
> > It might have found one thing:
> > 
> > : The test gives a 128 MiB cgroup a 4 MiB file that it reads repeatedly
> > : and a 512 MiB file whose reads force reclaim.  The 4 MiB file is the
> > : hotset: 1,024 pages we expect to survive the cold-file scans.
> > : 
> > : With three hot-file reads per scan, the kernel before the series (A)
> > : kept all 1,024 pages after warmup.  The 19-patch kernel (B) sometimes
> > : evicted every one: in 6 of 10 cycles in one run and 3 of 10 in another.
> > : Reading the hot file then took about 2.4-3.2 ms on B versus about 1.3
> > : ms on A.  B also scanned more pages.
> > : 
> > : The result depends on access rate: with one hot-file read per scan, B
> > : kept the pages and A mostly lost them.  So the series helped one
> > : workload but regressed this more frequently read one.  The trace points
> > : to hot pages being selected for eviction, but the run did not establish
> > : a safe correction or isolate which of the 19 patches causes it.
> 
> Ah I see, this is the typical hot cache pollution vs code cache
> pollution issue. Here it's trying to fit 512MB + 4MB in a 128MB
> cgroup, so clearly it won't fit and if the 512MB is the cold part,
> it will turns the memcg LRU over about 4 times.
> 
> Still TLDR (as LRU related things are always complex to explain):
> It's a trade off and I consider it a good one, and the problem will
> be fully covered by refault distance with no regression.
> 
> I'm not sure how the agent actually conducted it, and maybe in the test
> env LRU_REFS_WIDTH is shrunk?

I asked.  I'm just playing middle-man here ;)

: The test used the v7 patch's one-bit LRU_REFS_WIDTH.  It was not
; reduced further by the guest configuration.  The 512 MiB file was read
: once per cycle, so I agree it became a repeatedly refaulted set rather
: than a cold scan.

> 
> See this table which I collected from my VM (30 rounds):
> 
> setup    | 512M warm + 4M hot (3 reads)        | 64M hot (3 reads) -> 72M hot (loop)
> baseline | keeps the 4M (27/30)                | keeps 64M, FAILS to cache 72M (fd)
> FG       | LOSES 4M (14/30) try cache the 512M | keeps 64M, fully caches 72M
> FG+RD    | keeps the 4M (30/30)                | keeps 64M, fully caches 72M
> 
> The 64+72 column is to demostrate the stall-LRU problem: 64M is scanned
> 3 times, then it loops on the 72M set. Mainline over protects the old
> 64M set, so the new 72M only gets 64M cached and thrashes every scan
> (cost ~473ms per scan).  FG demotes the old set and caches 72M fully
> (only 5-7ms per scan now). The stall LRU issue is harder to handler
> as it could get stuck there forever.
> 
> Clearly for the 512M / 4M case we should not try cache the 512M part at
> all since it won't fit anyway. To solve that properly we can use refault
> distance, which is described in the cover letter (refault distance
> can help the workingset shift go faster too in some case, in this
> case is can help to prevent invalid shift). This RD code is also
> what I posted previously:
> 
> https://lore.kernel.org/linux-mm/avd5bI-b9y1nKWw5@KASONG-MC4/
> 
> Also results on Maxim case here:
> https://lore.kernel.org/linux-mm/CAMgjq7DDUHrHEXiGDnPn6+keL6VxWWMabAr-BRrNM_bwsKPZnQ@mail.gmail.com/
> 
> With the above refault distance adaption, FG + RD behaves better
> in all rounds.

The tested v7 series doesn't contain RD, and the May RFC may differ
from what I tested.  Once that's ready I can redo some testing if
that's useful.

> > And it proposed a little GUP speedup:
> > 
> 
> This one looks good to me, thanks!

Cool, please do whatever you like with it.
(are you sure that function should be inlined?  It's pretty large, has
several callsites).



I had it prepare and test a userspace repro for the possible issue
which it reported.  Hopefully useful.


: I reran the attached C program using the attached guest shell script in
: fresh x86-64 QEMU guests (64 vCPUs, two NUMA nodes, 16 GiB). A ended
: before the 19 MGLRU-FG v7 patches; B ended after all 19. Both used the
: same effective .config, with later queue patches excluded. Each run
: used ext4 files, a 4 MiB hot file read three times per cycle, a
: 512 MiB file read once per cycle, and a 128 MiB memory cgroup.
: 
: The A/B/B/A runs each completed ten cycles. After the first cycle,
: both A runs retained all 1,024 hot pages after every large-file scan.
: B retained none after six scans in its first run and four in its
: second. Mean hot-file read time over cycles 1-9 was 1.52/1.53 ms on
: A and 2.48/2.13 ms on B. B scanned 1.75 million pages per run,
: versus 1.28 million on A. There were no OOM events. The shell script
: and C source hashes matched in every guest, and all guests shut down.
: 
: The whole v7 series again loses the hot file in this workload. The
: 512 MiB file is reread each cycle, so its pages repeatedly refault.
: This comparison does not identify an individual patch responsible or
: test the proposed refault-distance changes.


#!/usr/bin/env bash
# Run as root in a disposable guest. Keep mglru-fg-hotset.c alongside this
# script, or pass the C file as its sole argument. Reboot between A/B runs.
set -e

src=${1:-mglru-fg-hotset.c}
cg=/sys/fs/cgroup/mglru-hotset

cc -O2 -Wall -Wextra -o mglru-hotset "$src"
dd if=/dev/zero of=/root/hot bs=1M count=4 conv=fdatasync status=none
dd if=/dev/zero of=/root/cold bs=1M count=512 conv=fdatasync status=none
sync
echo 3 > /proc/sys/vm/drop_caches
echo 0x0007 > /sys/kernel/mm/lru_gen/enabled
cat /sys/kernel/mm/lru_gen/enabled
mkdir "$cg"
test -e "$cg/memory.max"
echo 134217728 > "$cg/memory.max"
sh -c 'echo $$ > "$1/cgroup.procs"; exec "$2" "$3" "$4"' \
    sh "$cg" ./mglru-hotset /root/hot /root/cold
cat "$cg/memory.events"
grep -E '^(workingset_refault_file|pgscan|pgsteal|file) ' "$cg/memory.stat"
rmdir "$cg"


/*
 * MGLRU-FG hot-file eviction reproducer
 *
 * Compare A (without the 19 MGLRU-FG v7 patches) with B (all 19 patches).
 * Use the same effective kernel configuration and a fresh boot for each
 * run. The reported case used a 64-vCPU, two-node, 16-GiB x86-64 guest;
 * the 128-MiB memory cgroup, not guest RAM, provides the pressure.
 *
 * The companion run-mglru-fg-hotset.sh script performs all guest setup,
 * runs this program, prints the cgroup counters and removes what it
 * created. Put both files in one directory; inside each guest run:
 *
 *   chmod +x run-mglru-fg-hotset.sh
 *   ./run-mglru-fg-hotset.sh | tee /root/hotset-run.log
 *
 * Run once per fresh boot in A/B/B/A order. The script does not build or
 * select a kernel; boot the chosen A or B kernel before invoking it.
 * These are the script's guest operations, shown here for inspection.
 * Run the commands below as root inside each disposable guest. Use a
 * disk-backed filesystem with at least 516 MiB free for the input files;
 * /root on an ext4 guest root works. Do not put the files on tmpfs. The
 * guest needs 4096-byte pages, cgroup v2 with its memory controller, and
 * CONFIG_LRU_GEN=y. Prepare the files outside the constrained cgroup.
 * CONFIG_LRU_GEN_ENABLED need not be set: enable MGLRU at runtime below.
 * Check the guest before running: the commands below must print cgroup2fs,
 * 4096, memory, and at least 516 MiB of available disk space, respectively.
 *
 *   stat -fc %T /sys/fs/cgroup
 *   getconf PAGESIZE
 *   grep -w memory /sys/fs/cgroup/cgroup.controllers
 *   df -BM /root
 *
 * The memory controller must be enabled for children of the root cgroup:
 * after mkdir below, check that "$cg/memory.max" exists. If it does not,
 * enable +memory in the parent's cgroup.subtree_control in a guest with
 * a suitable cgroup hierarchy, then recreate the child and check again.
 * Stop if any prerequisite fails; an unbounded run is not comparable.
 *
 *   cc -O2 -Wall -Wextra -o mglru-fg-hotset mglru-fg-hotset.c
 *   dd if=/dev/zero of=/root/hot bs=1M count=4 \
 *      conv=fdatasync status=none
 *   dd if=/dev/zero of=/root/cold bs=1M count=512 \
 *      conv=fdatasync status=none
 *   sync
 *   echo 3 > /proc/sys/vm/drop_caches
 *   echo 0x0007 > /sys/kernel/mm/lru_gen/enabled
 *   cat /sys/kernel/mm/lru_gen/enabled
 *   cg=/sys/fs/cgroup/mglru-hotset
 *   mkdir "$cg"
 *   test -e "$cg/memory.max"
 *   echo 134217728 > "$cg/memory.max"
 *   sh -c 'echo $$ > "$1/cgroup.procs"; exec "$2" "$3" "$4"' \
 *      sh "$cg" ./mglru-fg-hotset /root/hot /root/cold
 *   cat "$cg/memory.events"
 *   grep -E '^(workingset_refault_file|pgscan|pgsteal|file) ' \
 *      "$cg/memory.stat"
 *   rmdir "$cg"
 *
 * The drop_caches command discards the guest's page cache, including
 * unrelated cached files: run it only in the disposable guest. Verify
 * that lru_gen/enabled reads back as 0x0007 and memory.events shows no
 * oom or oom_kill. Create a fresh cgroup for each run. Repeat with fresh
 * boots in A/B/B/A order to see whether results vary between runs.
 * Check that each run prints exactly ten cycle lines and exits with 0;
 * retain its source checksum, boot ID, output and cgroup counters. A
 * missing controller, OOM kill, or failed read invalidates that run.
 *
 * Each cycle reads every page of the 4-MiB file three times with pread,
 * reads every page of the 512-MiB file once, and uses mincore on a
 * never-touched mapping of the hot file to count its cached pages. There
 * are ten cycles. The 512-MiB file is reread on each cycle: later scans
 * refault pages from this file, so it is not a one-time cold scan.
 *
 * hot_resident reports the hot pages present immediately after that
 * cycle's large-file scan, out of 1024 possible pages. hot_ms measures
 * the three hot-file reads BEFORE the large-file scan in that cycle.
 * Eviction reported at the end of cycle N can therefore slow the hot
 * reads in cycle N+1. The observed A runs retained 1024/1024 after
 * warmup; B sometimes retained 0/1024. Compare paired run counts and
 * timings, not one cycle alone. mincore observes page-cache residency;
 * this program does not measure refault distance or establish why the
 * pages were selected for eviction.
 */
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <time.h>
#include <unistd.h>

enum { PAGE_BYTES = 4096, HOT_BYTES = 4 * 1024 * 1024,
       COLD_BYTES = 512 * 1024 * 1024, CYCLES = 10 };

static double seconds(void)
{
	struct timespec ts;

	if (clock_gettime(CLOCK_MONOTONIC, &ts)) {
		perror("clock_gettime");
		exit(1);
	}
	return ts.tv_sec + ts.tv_nsec / 1e9;
}

static void read_pages(int fd, size_t bytes, int passes)
{
	char buf[PAGE_BYTES];

	for (int pass = 0; pass < passes; pass++) {
		for (size_t offset = 0; offset < bytes; offset += sizeof(buf)) {
			ssize_t n = pread(fd, buf, sizeof(buf), (off_t)offset);

			if (n != sizeof(buf)) {
				if (n < 0)
					perror("pread");
				else
					fprintf(stderr, "short pread at offset %zu\n", offset);
				exit(1);
			}
		}
	}
}

static int open_file(const char *path, off_t min_size)
{
	struct stat st;
	int fd = open(path, O_RDONLY);

	if (fd < 0 || fstat(fd, &st)) {
		perror(path);
		exit(1);
	}
	if (!S_ISREG(st.st_mode) || st.st_size < min_size) {
		fprintf(stderr, "%s must be a regular file of at least %lld bytes\n",
			path, (long long)min_size);
		exit(1);
	}
	return fd;
}

int main(int argc, char **argv)
{
	unsigned char present[HOT_BYTES / PAGE_BYTES];
	double start, hot_ms, cold_ms;
	void *mapping;
	int hot, cold;

	if (argc != 3) {
		fprintf(stderr, "usage: %s HOT_FILE COLD_FILE\n", argv[0]);
		return 2;
	}
	if (sysconf(_SC_PAGESIZE) != PAGE_BYTES) {
		fprintf(stderr, "this test needs 4096-byte pages\n");
		return 2;
	}
	hot = open_file(argv[1], HOT_BYTES);
	cold = open_file(argv[2], COLD_BYTES);
	mapping = mmap(NULL, HOT_BYTES, PROT_READ, MAP_SHARED, hot, 0);
	if (mapping == MAP_FAILED) {
		perror("mmap");
		return 1;
	}
	for (int cycle = 0; cycle < CYCLES; cycle++) {
		size_t resident = 0;

		start = seconds();
		read_pages(hot, HOT_BYTES, 3);
		hot_ms = (seconds() - start) * 1000;
		start = seconds();
		read_pages(cold, COLD_BYTES, 1);
		cold_ms = (seconds() - start) * 1000;
		if (mincore(mapping, HOT_BYTES, present)) {
			perror("mincore");
			return 1;
		}
		for (size_t i = 0; i < sizeof(present); i++)
			resident += !!(present[i] & 1);
		printf("cycle=%d hot_ms=%.2f cold_ms=%.2f "
		       "hot_resident=%zu/1024\n",
		       cycle, hot_ms, cold_ms, resident);
		fflush(stdout);
	}
	munmap(mapping, HOT_BYTES);
	close(cold);
	close(hot);
	return 0;
}

