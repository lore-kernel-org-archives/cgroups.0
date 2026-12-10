Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892301;
	b=FQn34WEYO96UC7AFqGLg0MRDUoHOX/6++EPvtbwxSRfT4YgFXOaiZichSlXD8F9cDSJv
	 KfrbYqbWMn5VKo3ig0oZlpRamUigOCVnuYRWYW5nHX1i8JFnBoKwYwb4BtGOeBEEWJxge
	 4a+65NcUWvZRGbYxrgxRqd0idNAs/fZbATy4OFzzn/IrKKhnnIIvZcg8IUS00Fxq4BeJI
	 YYMPqBvClECaIwH5lYgGJtkg9xqYbNOVPsjiH8FCv4SlYoyihR0Fj1MSjpl51kLnB6eNX
	 do4IoJUTKp4A6C31Vo4essEahkm1MwIgeJc3VV4DCQHyazTnt3LtlaPUvYf22lUzKxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892301;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=u0fSzKUFIInnJEj4Ebcm4UfJih75Mf+4kPWPb46z+9Q=;
	b=ap5djDELofHiseOOQBv3jG4bLLPfHmuDPAV/4mmy0JJSWt2tT6XHqfHKw31WMOCnMPC3
	 oHsV7u/krluUL0FYgoHpoI3CnV3V/gv3xCcQXvBKRvmMVO0PXiPifhMUUp0TC3Whkpro3
	 HWMzWywHkgPVmn4+isE6KLxcF0mjJU91fLU6VZsMZysG460Al4v6ui7anLj6N1um2ZpWN
	 1hYKn2Uofb+sf+yRnTmUGUH8RYw09hg2osEeBSHQjJggyLf1VQjQL8/iq4+yIN6JeKcst
	 Q4430nWJB5PrFxJUs9bJqqyi1VF+QghXdZEP/HgpgtD+MB3cwVIxX0Iixuur4RazTCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vEZx0Nii;
	arc=none smtp.remote-ip=91.218.175.214
Received: from mta0.migadu.com (out-214.mta0.migadu.com [91.218.175.214])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0860B606A31A
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 08:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0860B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vEZx0Nii
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GQnvixkVSA7xY7aGwLH5Q/UYKdr9QwWJKYu9vtAIMu8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796892299; v=1; x=1797497099;
 b=vEZx0NiiyxPb24P/bjWgx67HaqYypeLy8G35eWxwUYy4LJqvMaAeaVDEEa8UUqQRV+N4dfii
 O0DFhkz7Z/WitPVWoMa61j6qEkkUIQKBBsTRtQBfKwLa7uo040rIOuVW+Zfvrm+L8ewgUDlERGE
 MPWb7JxovDHkSS69rNisB29c=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fa395b71e65aa123;
	Thu, 10 Dec 2026 08:44:59 +0000
X-Mizu-Trace-ID: fa395b71e65aa123
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210083855.482119-1-hui.zhu@linux.dev>
Date: Thu, 10 Dec 2026 16:44:44 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 Hui Zhu <zhuhui@kylinos.cn>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <5A9E637A-7D7F-45DD-8C16-9A7611D21231@linux.dev>
References: <20261210083855.482119-1-hui.zhu@linux.dev>
To: Hui Zhu <hui.zhu@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 10, 2026, at 16:38, Hui Zhu <hui.zhu@linux.dev> wrote:
>=20
> From: Hui Zhu <zhuhui@kylinos.cn>
>=20
> This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.
>=20
> The dying-memcg stat redirection relies on a synchronization
> contract: an updater that observes !CSS_DYING must land its
> per-cpu increment before reparent_state_local() moves the local
> stats to the parent.  The original code held rcu_read_lock()
> across the check and the update, and the css kill path keeps at
> least two RCU grace periods between setting CSS_DYING and
> reparenting (percpu_ref_kill_and_confirm() + queue_rcu_work()),
> which drains any in-flight updater.
>=20
> The reverted commit dropped the RCU lock from the fast path and
> only disabled preemption later, at get_cpu() inside
> __mod_memcg_state().  On PREEMPT_RCU the updater can be preempted
> between the CSS_DYING check and the update; the context switch
> reports a quiescent state, the grace period completes, and
> reparenting runs before the increment lands.  The delta is then
> stranded in the dying child and lost permanently.  This affects
> local stats only (cgroup v1 memory.stat, lruvec state_local/
> shadow), typically via workingset_refault(); v2 hierarchical
> stats uploaded through the rstat tree are unaffected.
> CONFIG_PREEMPT_NONE/VOLUNTARY are unaffected as there is no
> schedule point in the window.
>=20
> An alternative fix was attempted: move get_cpu()/put_cpu() into
> the helper and preempt_disable() before the CSS_DYING check, so
> no quiescent state can be reported between check and update.
> This closes the race but regresses the fast path.
>=20
> Testing was done in QEMU (x86_64, 10 vCPU, 8G, KVM) with
> PREEMPT_DYNAMIC + PREEMPT_RCU, CONFIG_MEMCG_V1=3Dy, classic LRU
> (lru_gen=3D0) and preempt=3Dfull.  Correctness used a deterministic
> A/B race test: a debug patch widens the check->update window of
> workingset_refault() updates and counts increments that land
> after reparenting (debugfs "stranded").  The optimized kernel
> stranded 50/50 rounds (positive control); the preempt_disable
> fix stranded 0/50, confirming it fixes the race.  Performance
> used an anon churn benchmark (madvise(MADV_DONTNEED) + refault
> loop in a memcg, pages/s median of 7 runs), with an A/B/A boot
> order to cancel drift.  The fix measured ~1.2% slower than the
> optimized kernel and ~0.5% slower than this revert (1172714 vs
> 1178173 pages/s).
>=20
> The unconditional rcu_read_lock() restored here is only a
> nesting count under PREEMPT_RCU, so reverting fixes the race at
> lower cost than the preempt_disable fix and avoids its
> overhead.  Revert the optimization.
>=20
> Fixes: 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is =
not dying")
> Cc: stable@vger.kernel.org
> Reported-by: Muchun Song <muchun.song@linux.dev>

Reported by Sashiko ;)

> Link: =
https://sashiko.dev/#/bug/linux-af13cf54-9e88-4cbe-98b0-9232cb232a7a
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

