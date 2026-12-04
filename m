Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421446;
	b=5s4XUqAfN0HZp7oaICxF2PVmusJEH8tdJvwN6O0o2P4F24WPV9pT4HdUgNwwc7bR0voZ
	 k84rftm/gEH69XbdzbZPSIPpi/3T+qWIc1eL1phpzimO2StFXjAOrDTz+2bKIg0RRIBax
	 uJc5BJDsGgGJ5bjJl4pmjrbsnxFwiARqCc9ZH9kIYogIWmEUIjHzMe8Bgjkcbeyk4QNio
	 W3m11akWwmnztNTKS0myaCUOOGA2RAYCptRJEKUsbLAPyql6mfPUR2Tk983hyZzWDFO+P
	 l95+/doprJRALZg+Lj95oK8tQh68reKjzdonkM+4Aub6V2qGj82ezixTHQ9IfiSG47w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421446;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HHEmSlaN43qz0bxCivdNWjI8Bfv326motVfgEh6z1YI=;
	b=O63+HCVHN3607rbpeTMC6DZafzb9/kSz7XAaqgNrRGcUt3Ik08LveidaESQQZs/1h25d
	 KwPDZxxx6CCeJB3lf9SfqAICFQReUjAe7ebZtKM69YGuzuAFaRWdMHXelBPTblcB6Zp4h
	 r45xCJi8/phcZngY5dVhpRvl0Xt7/qV4xwDejgQS5YWid+JYE/qD7RtVTTT7Na7HUCgCD
	 /yMZurKNJZjgAgrj2SxORItQdOpeZeDs5rs/Rd4ahLGJ1/IHmfRFQ1902ZXeK4lsw0QuX
	 nWk1rAa2cw8zXV1Gd5pRtP4KIFOGDxryrX7/nmPf8B6tnwicDk8x7iz8vwPWrW3j5nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bgygWWuP;
	arc=none smtp.remote-ip=91.218.175.115
Received: from mta0.migadu.com (out-115.mta0.migadu.com [91.218.175.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C65606A6A0
	for <cgroups@vger.kernel.org>; Fri,  4 Dec 2026 21:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02C65606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bgygWWuP
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RpabAeC60+IvT000vSmswQYbo6b9UKjFMs0CeeqCFdg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796421444; v=1; x=1797026244;
 b=bgygWWuPKwnn4qJaQhnIGRg3WucOYjdCSgqaduORnIaT5HSeKtev7TUciAQFxFy5C9fDZQlU
 QPF4Z7R+GO6i4OawbyvJJ+jrSktroUWDrOZ55VyCTdT7F1CPNE46YWu1xBao7AYVK7N7ME+cYLi
 CpvfQSF//evyuceLbtbW0znY=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dd04475811b1da30;
	Fri, 04 Dec 2026 21:57:23 +0000
X-Mizu-Trace-ID: dd04475811b1da30
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Meta kernel team <kernel-team@meta.com>,
	bpf@vger.kernel.org
Subject: [PATCH 2/2] memcg: make memcg_uncharge_kmem() NMI safe
Date: Fri,  4 Dec 2026 13:57:09 -0800
Message-ID: <20261204215709.4129739-3-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261204215709.4129739-1-shakeel.butt@linux.dev>
References: <20261204215709.4129739-1-shakeel.butt@linux.dev>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On architectures where this_cpu operations are not NMI safe but atomics
are (CONFIG_MEMCG_NMI_SAFETY_REQUIRES_ATOMIC), MEMCG_KMEM updates that
can run in NMI must go through account_kmem_nmi_safe(). The objcg charge
and uncharge paths do, but memcg_uncharge_kmem() still calls
mod_memcg_state() directly.

memcg_uncharge_kmem() runs in NMI when kmalloc_nolock() or
kfree_nolock() has to evict an object stock slot that holds at least a
page of charged bytes:

  __refill_obj_stock()
    drain_obj_stock_slot()
      memcg_uncharge_kmem()
        mod_memcg_state()

If the NMI interrupted mod_memcg_state() on the same CPU, the nested
read-modify-write of the per-CPU MEMCG_KMEM counter, or of the rstat
update counter, loses one of the two updates.

Use account_kmem_nmi_safe() in memcg_uncharge_kmem(). Outside NMI it
still calls mod_memcg_state(), so nothing changes there.

Hitting this needs slub_debug, because on these architectures
kmalloc_nolock() only works on slab debug caches. It also needs a base
page size below 64K, because an object stock slot holds at most
U16_MAX bytes, and a kernel without PREEMPT_RT, where local_trylock()
always fails in NMI.

Kernels without commit afe9ae3fda96 ("mm: memcontrol: factor out memcg
kmem uncharge sequence") have the same mod_memcg_state() call
open-coded in drain_obj_stock_slot(), or in drain_obj_stock() in older
ones. Backports to them need the change there.

Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 mm/memcontrol.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 53e688083350..4289eb5a6d06 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -136,10 +136,11 @@ bool mem_cgroup_kmem_disabled(void)
 }
 
 static void memcg_uncharge(struct mem_cgroup *memcg, unsigned int nr_pages);
+static inline void account_kmem_nmi_safe(struct mem_cgroup *memcg, int val);
 
 static void memcg_uncharge_kmem(struct mem_cgroup *memcg, unsigned int nr_pages)
 {
-	mod_memcg_state(memcg, MEMCG_KMEM, -nr_pages);
+	account_kmem_nmi_safe(memcg, -nr_pages);
 	memcg1_account_kmem(memcg, -nr_pages);
 	if (!mem_cgroup_is_root(memcg))
 		memcg_uncharge(memcg, nr_pages);
-- 
2.53.1-Meta

