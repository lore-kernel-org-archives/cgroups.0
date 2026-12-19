Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685216;
	b=BzeTOuMTkROBh7MNLjhNZL0xIw29hoWjnZ7LhuLy0HhiaAAzIj1Wt//Zx08zN8ukw61q
	 sv98xvIgQKjnYyHNSMYkZQjMUWpfIeM+sl3sj9Ww+ODd/VE00jmkp9EZj/CLy4QlNsc4n
	 sJABYBSZwX8jkwDVmR5FhSuI6/QIo6JiUYGR8fv+b33K0TAGIjlTpvPXag98tcLU9P0bk
	 Jkw50yYwKExoUSogWS/Q7Sb5P0eTMp+4okuhAL5K/r625d4ElMpNIJxsvgGnzyoLhCniQ
	 sIuMmpnqeIm3ec+un1FEjCCkzqODk0woQrE1w3DeQKUonXQAq73oKOAnVjEViSIu0HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685216;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=lzMnY9FkM/FNFh0txdT/JFaucfGD6ewEC5ebC1Gn8G8=;
	b=WKOKKoqiHIi0RueFvXYgIr9LQgrm8z8j6rmRIlsCDsj97B5bw01zo7qlV7uQWRwgEL2B
	 3wyhY5lmNaIJM/dD26FzIqPCPCUVRDG56ogTbw0784xClgE9NFAoN+ze1mrNdBkCMQk5n
	 dzko+emNQX76spC1jQdTKwOoSaOlR95WCs98cP5kZcWV7zB4Drkqio15UFf6nWORIQT3v
	 m8e7316yADmmRVmelQrLdHoebpariFFVS9LUf3boQwjlBwADHp8+Dvs718ojDlOxWeRRH
	 o8gbl2VtSbyQ6iYYBr2iNqkd3uVtbPF57Z53j8fNRWQ79hM+4mC5sekwIeYt1Xtc9sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ud9zk9yT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01429606A336;
	Sat, 19 Dec 2026 13:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ud9zk9yT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AE091F000D9;
	Sat, 19 Dec 2026 13:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685215;
	bh=lzMnY9FkM/FNFh0txdT/JFaucfGD6ewEC5ebC1Gn8G8=;
	h=From:To:Cc:Subject:Date;
	b=Ud9zk9yTbhuH9beDNSmO7etmTw+NYgZqvVtj5zcoo9rZWiCdVbGiXiUy5ntNGe4Nh
	 igShSa7XwYmy0ITiwjSRD4xCVb/Gr9jzofmMMvK4TF50FWky4hD9aCBn85YuSodLz7
	 CEItnieA7oLsdPxvACF8kX8mZnL3IfdXOcY16eDnCjxrWkWHbq5rBEaB+8LkHh1z31
	 srCrRirwN0OCDkEYPteLP3dLMjCcRFKvgzE/bh2KfQfyICoIVO+yJAmvDF0ywOxDqO
	 p2AsT3qXR0GriL3a9+PepPhkrCdNvcrZYcuxVW1rtTtIKHWCZXXLJ59LHeBhzM7P4S
	 4Yu1Rxfa+XlUA==
From: Christian Brauner <brauner@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>
Cc: Christian Brauner <brauner@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Muchun Song <muchun.song@linux.dev>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org
Subject: memcg: kmem pages freed with put_page() don't use the per-cpu stock?
Date: Sat, 19 Dec 2026 13:59:53 +0100
Message-ID: <20261219-unstimmigkeiten-kuhhandel-revitalisieren-9c98f7e12a92@brauner>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6714; i=brauner@kernel.org; h=from:subject:message-id; bh=1WE0mjbab3grpO9KcERP0fqX99uSp0UFB/t0gwMlRcY=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJn/T8BxiHls+zWPTY9d/YZNkIPUWZ3FlNdIio KTQiJqF9AaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayZ/0wAKCRCOsFbVPuyx LcRDEACgP0dGW7xjnf0gJwgzdwKPgxmuIoZLYE5aktHM6PaNy3BSpLaJWUnJ9e8WfzLhQU3BbCd w1BkJtFY3FsKTCm+EFB7xheARf1lqal1iZLuPTQ+ibuK3vb1iAzNHfqDNZltc2v0pDs3/rGuOr3 kf1FzyqkfcCST7aKWWiPe+EBSMZvZkolEWbcLePfGRH9QBSyEKIgeEadPANdk3OpJoqokqXdB85 MFHA7w0KJjGONo5oN58kskgHivxOe0CJXNUp6F+RAkyaj+HSv/tY7jVGYmgVY5KzMvWZmvzkdAG SI3ofvRHRh7KRGMNMpvygd0ctS0NpWZG1NiQNpQtmnNL3f1rx6uNZgCcRMEqFvO5lp1tUvDJ32j cvBFtLkuTfGHifTsw4CrObIWLxlI6Vp5Wzd+1W7wQ0QaO0sh1t2dMGc0kScuvXKNlMSQJUwkTWV RVpdspwP9mZwHCLM+1dXVraRHYN7bj9vGNt7eHDiVL0IUCKmDiFkdC0Qzz/A3BpEHHKHgRD40v4 b4WGRCnJoxXSFw5R2UbuaAGp9D3ypeTtXItFZ1IxCUSUY1M9npHizJOThS+8fozE6UNeU/Fc1qe MBAKPYsJQbX/fdzKX+jL+4lZlzYcEZEku771Nmr0Q8kq1WXjiw2dMUlzlmHeJMS0f1ciSyhvke8 D5VeyW9Acu
 kgzdw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

I've been testing pipes on a big machine and ended up looking at memcg.
This is mainline without any patches and I have a question about what
I'm seeing.

A pipe allocates its pages with GFP_HIGHUSER | __GFP_ACCOUNT so they're
charged as kmem. Once a buffer has been read its page is released with
put_page(). The pipe keeps a few pages around for the next write. The
rest is freed: A __single page at a time__. For a page that is charged
that means:

put_page()
-> __folio_put()
   -> mem_cgroup_uncharge()
      -> __mem_cgroup_uncharge()
         -> uncharge_folio()
         -> uncharge_batch()
            -> memcg_uncharge()
               -> page_counter_uncharge()

and page_counter_uncharge() does an atomic on the usage of the memcg
and of every ancestor up to the root. __For every single page__. The
per-cpu stock isn't used at all afaict.

The charge side does go through the stock. try_charge_memcg() only goes
to the page counters once every MEMCG_CHARGE_BATCH pages. And the kmem
uncharge in the page allocator goes through the stock as well. If the
same page was freed with __free_page() it would be:

__free_page()
-> __free_frozen_pages()
   -> __free_pages_prepare()
      -> __memcg_kmem_uncharge_page()
         -> obj_cgroup_uncharge_pages()
            -> refill_stock()

So with put_page() the CPUs that free pipe pages never give anything
back to their stock and walk the page counters for every page. And the
CPUs that allocate them run out of stock every 64 pages and walk the
page counters as well.

On a machine with a lot of CPUs this gets __really expensive__. I'm
testing on a machine with two EPYC 9965: so 768 CPUs. The kernel is
mainline at 55b53566aca7 with Ubuntu 26.04's config and
CONFIG_PREEMPT_LAZY. This is an ssh session so everything runs in:

/user.slice/user-1000.slice/session-8.scope

That's 3 memcgs below the root and no limit is set on any of them.

The test is N pipes with one writer and one reader process each. Every
write() and read() is a 4k packet and the tasks aren't pinned. I let
that run for 10 seconds and calculated the time per write() over all
pairs:

                                as is      root cgroup   nokmem
  384 pairs (1 task per CPU)    17.31 ns   1.27 ns       1.19 ns
  768 pairs (2 tasks per CPU)   7.14 ns    1.66 ns       1.62 ns

"nokmem" is the same session after booting with cgroup.memory=nokmem.
IOW, the machine does 58 million write()s per second as is and 787
million when the pages aren't charged.

stress-ng --pipe 768 --verify shows the same thing. It reports 656 MB/s
per stressor as is and 2924 MB/s with cgroup.memory=nokmem.

In the profile for the 384 pairs 55% of all cycles are spent freeing
pipe pages and page_counter_uncharge() alone is 14.6%.

Shakeel's f2d21fb73df6 ("memcg: trim the per-cpu charge stock instead of
draining it") is similar. That was a socket workload where write()
charged 1 page and read() uncharged 2 pages on the same CPU and that
kept draining the stock. Running from the root memcg recovered the
performance there as well. But the socket uncharge does go through
refill_stock(). The put_page() of a pipe page never gets there.

So I have 2 questions:

- Any reason why uncharging a single kmem page in
  __mem_cgroup_uncharge() goes directly to the page counters and not
  through the stock like obj_cgroup_uncharge_pages() does?

- If that should change is that something for memcg or should callers
  that free a single accounted page at a time stop using put_page() for
  it?

I haven't changed anything yet. I wanted to ask first.

To reproduce this you need a machine with a lot of CPUs. I only have
numbers from this one. Either use stress-ng:

stress-ng --pipe $(nproc) --verify --metrics --timeout 60

or the small program below:

gcc -O2 -o pipe-pairs pipe-pairs.c
./pipe-pairs

Then compare 3 runs:

(1) as is, in whatever cgroup your shell is in
(2) from the root cgroup, as root:

    echo $$ > /sys/fs/cgroup/cgroup.procs
    ./pipe-pairs

(3) after booting with cgroup.memory=nokmem

// SPDX-License-Identifier: GPL-2.0
/*
 * pipe-pairs [PAIRS [SECONDS]]
 *
 * PAIRS pipes with one writer and one reader process each. Every
 * write() and read() is one 4k packet. Prints how many write()s all
 * pairs got done per second. PAIRS defaults to half the number of CPUs.
 *
 * gcc -O2 -o pipe-pairs pipe-pairs.c
 */
#define _GNU_SOURCE
#include <fcntl.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/mman.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

struct count {
	unsigned long writes;
} __attribute__((aligned(64)));

static struct count *counts;
static char buf[4096];

static void writer(int fd, struct count *count)
{
	while (write(fd, buf, sizeof(buf)) > 0)
		__atomic_store_n(&count->writes, count->writes + 1,
				 __ATOMIC_RELAXED);
}

static void reader(int fd)
{
	while (read(fd, buf, sizeof(buf)) > 0)
		;
}

static unsigned long total(int pairs)
{
	unsigned long sum = 0;

	for (int i = 0; i < pairs; i++)
		sum += __atomic_load_n(&counts[i].writes,
				       __ATOMIC_RELAXED);
	return sum;
}

static double now(void)
{
	struct timespec ts;

	clock_gettime(CLOCK_MONOTONIC, &ts);
	return ts.tv_sec + ts.tv_nsec / 1e9;
}

int main(int argc, char *argv[])
{
	int pairs = sysconf(_SC_NPROCESSORS_ONLN) / 2;
	int secs = 10;
	unsigned long before, after;
	double start, end;

	if (argc > 1)
		pairs = atoi(argv[1]);
	if (argc > 2)
		secs = atoi(argv[2]);
	if (pairs < 1 || secs < 1)
		return 1;

	counts = mmap(NULL, pairs * sizeof(*counts),
		      PROT_READ | PROT_WRITE,
		      MAP_SHARED | MAP_ANONYMOUS, -1, 0);
	if (counts == MAP_FAILED)
		return 1;

	/* The children are in our process group. */
	setpgid(0, 0);
	signal(SIGTERM, SIG_IGN);

	for (int i = 0; i < pairs; i++) {
		int fds[2];

		if (pipe2(fds, O_DIRECT))
			return 1;

		for (int w = 0; w < 2; w++) {
			pid_t pid = fork();

			if (pid < 0)
				return 1;
			if (pid)
				continue;

			signal(SIGTERM, SIG_DFL);
			close(fds[!w]);
			if (w)
				writer(fds[1], &counts[i]);
			else
				reader(fds[0]);
			_exit(0);
		}
		close(fds[0]);
		close(fds[1]);
	}

	/* Let them all get going. */
	sleep(1);
	before = total(pairs);
	start = now();
	sleep(secs);
	after = total(pairs);
	end = now();

	kill(0, SIGTERM);
	while (wait(NULL) > 0)
		;

	printf("%d pairs: %.1f million write()s/s, %.2f ns each\n",
	       pairs, (after - before) / (end - start) / 1e6,
	       (end - start) * 1e9 / (after - before));
	return 0;
}
