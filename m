Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959533;
	b=gxPqNAFvJf40D1vq+OFIfehRpdUN0b0llLAGrO72YpGqhAvGEU9/NXM4OFuV0qaDtU+h
	 VRGVa/4JE4C/b6rDdDKoszvbe9e7d9htnBN/qvpgrUwbvEJ5ngUC/7roykbzW8HagWY/Z
	 kHns/bi3ZHeopPD5gs1V15kqie9LaQIChDJBx1L1UmmIfcnKa/kaCFSBvW3K4XxzeU0MI
	 EAzI3cTTE5Q3MnqeKq4VHNqZEcL6UQ+CwOjco2l/m+5Z2i2SfIps95W8vGmWrocngLuoI
	 2MG3rwp3QMKXjgHImRjcUHsRGmIMqGcPcAelAPiYMkZPYe28afUPS8ovR6bh3zARlCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959533;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=785dvHWOSrDshhgaJQbDh96xk/xOp2RFuxMd5b/O46Q=;
	b=YgHpz2RZ6B/ACBkWcE919Ac6nltC8T81yOlOSKwecXncyB0tfkLYxzuYNMHV7HqqeKd9
	 D6uXeeqJpgLG8pSYDuIbV0PmPY+EpQfXD9OLsYCpU+J3ninC8EggPFYdeqhl636F6D+7I
	 S2eYLjDYrzymfHG8MK+FXWjySahybx6dUahswGua9BzyX7gTORt/zA+9+RucGFdt+CR5U
	 r3GDfVYDf5UHWvgr1AVHx8i/GzbwbHGWGqpqYK8pbOZJeXSSPlnPy8T2QlhFqX8yPDSnD
	 uOxAxjMMbgItPP5zXNGvQd0TzClHIg+Rk1FCoi1b7GOEvapJBhK3Gt+cqqV3DaH1UEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jjyJ3B+W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6246D606A31A;
	Fri, 11 Dec 2026 03:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jjyJ3B+W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4740F1F0092B;
	Fri, 11 Dec 2026 03:25:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796959532;
	bh=785dvHWOSrDshhgaJQbDh96xk/xOp2RFuxMd5b/O46Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jjyJ3B+W1VzsUOdx4l8NPxmmHfSnS2WuJ/2S0FSf2W7pdJYFcBUtpe+qNV8/o9SdQ
	 C2lZHf9yMGDZz69z0/+Ou20zub6p6x3Zs1gWtTc9QSXlbUk7Dfnj4heIO1YKidoOtO
	 QL1quYwcuZzXrIMmDtOFV6CEVXqzJw3l75NEwO18=
Date: Thu, 10 Dec 2026 19:25:31 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Muchun Song <muchun.song@linux.dev>
Cc: Hui Zhu <hui.zhu@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>,
 stable@vger.kernel.org
Subject: Re: [PATCH] Revert
 "mm: memcg: skip the RCU lock when the memcg is not dying"
Message-Id: <20261210192531.eab18d91d2400ef411dde389@linux-foundation.org>
In-Reply-To: <5DB37449-98A0-4755-A3E9-0BA487BED23C@linux.dev>
References: <20261210083855.482119-1-hui.zhu@linux.dev>
	<20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
	<5DB37449-98A0-4755-A3E9-0BA487BED23C@linux.dev>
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

On Fri, 11 Dec 2026 10:31:39 +0800 Muchun Song <muchun.song@linux.dev> wrote:

> 
> 
> > argh.
> > 
> > Please have that empathy thing.  Understand that your recipients are
> > humans who are buried in this llm-generated-etc.
> > 
> > The first thing we humans ask is "why should I care".  So tell us! 
> > Right there in the first paragraph in three lines or less!
> > 
> > Fortunately we recipients have LLMs too.  With some prodding, mine
> > produced this changelog:
> > 
> > : A memcg stat update which races with removal of that memcg can be lost
> > : on preemptible kernels, leaving the parent's cgroup v1 memory.stat and
> > : workingset shadow-node counts slightly off for good.  Found by Sashiko.
> > : 
> > : This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
> > : 
> > : That commit stopped taking rcu_read_lock() when the memcg is not dying.
> > : With CONFIG_PREEMPT_RCU the task can then be preempted between that
> > : check and the stat update.  The grace period which the css kill path
> > : waits for ends, reparent_state_local() moves the memcg's local stats to
> > : the parent and the update lands in the dead memcg.
> > : 
> > : Disabling preemption across the check and the update also fixes this,
> > : but it measured 0.5% slower than the revert.
> > 
> > What do we think of that replacement?
> 
> Great.

Right.  I pasted in Harry's version instead :)

> Ever since AI came along, people's commit messages seem to carry way
> more information, making them really hard to read.

In some ways.  It used to be the case that a large part of my life was
trying to turn non-English-speaking people's changelogs into something
which I (and hopefully others) could understand.  No longer a problem!

I think the LLM-generated wall-of-words is potentially useful, but only
to other LLMs.  So a happy compromise would be for us to put
human-compatible text in the changelog and place the LLM stuff below
the "---".  So recipients can then paste the whole thing into their own
LLM and prod, poke, ask questions, seek alternatives, check prior
mailing list discussions, etc.


Here's what I queued:

From: Hui Zhu <zhuhui@kylinos.cn>
Subject: Revert "mm: memcg: skip the RCU lock when the memcg is not dying"
Date: Thu, 10 Dec 2026 16:38:55 +0800

This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.

Commit 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is
not dying") assumed that the RCU read lock is only needed for the walk
from a dying memcg up to a non-dying ancestor, and skipped the RCU read
lock when the memcg is not dying.

The commit overlooked that the RCU read lock is required to guarantee
that non-hierarchical stats are reparented and do not get lost. As a
result, it broke the ordering between stat updates and reparenting.

The sequence of memcg offlining is as follows:

  1. Set CSS_DYING
  2. Wait for RCU grace period
  3. Do reparenting via mem_cgroup_css_offline()

Paired with rcu_read_lock()/rcu_read_unlock() in the stat update path,
this guarantees that either:

  1) the updater sees CSS_DYING flag and redirects it to the first
     non-dying ancestor, or

  2) the update is applied to a memcg that may be dying, but if the
     memcg dies in the meantime, RCU guarantees that the update
     completes before reparenting, so it is reparented correctly.

Without RCU, reparenting can complete between the dying check and the
stat update, and the update is then lost in the dying memcg because its
stats have already been moved to the parent.

Revert the commit to ensure non-hierarchical stats do not get lost.

[harry@kernel.org: redo changelog]
Link: https://patch.msgid.link/20261210083855.482119-1-hui.zhu@linux.dev
Fixes: 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is not dying")
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Muchun Song <muchun.song@linux.dev>
Closes: https://sashiko.dev/#/bug/linux-af13cf54-9e88-4cbe-98b0-9232cb232a7a
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: <stable@vger.kernel.org>

 mm/memcontrol.c |   14 --------------
 1 file changed, 14 deletions(-)

--- a/mm/memcontrol.c~revert-mm-memcg-skip-the-rcu-lock-when-the-memcg-is-not-dying
+++ a/mm/memcontrol.c
@@ -915,17 +915,6 @@ static long memcg_state_val_in_pages(int
 static inline struct mem_cgroup *
 get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked)
 {
-	/*
-	 * Fast path: the caller holds a reference to @memcg, so reading
-	 * its CSS_DYING flag without the RCU lock is safe.  The RCU lock
-	 * is only needed to walk up to a non-dying ancestor, which
-	 * happens only while a memcg is actually being offlined.
-	 */
-	if (!memcg_is_dying(memcg)) {
-		*rcu_locked = false;
-		return memcg;
-	}
-
 	rcu_read_lock();
 	*rcu_locked = true;
 
@@ -937,9 +926,6 @@ get_non_dying_memcg_start(struct mem_cgr
 
 static inline void get_non_dying_memcg_end(bool rcu_locked)
 {
-	if (!rcu_locked)
-		return;
-
 	rcu_read_unlock();
 }
 
_

