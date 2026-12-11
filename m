Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979798;
	b=20zenQZUgbwveOSDh5v6hx8XXq7vGVf1Z8/FFnx79ls+pM13RgHqDZoLMkfqupgCmiUj
	 nBpPKQSpET7iRR2N2qODauY3fS0DJiich+R/i++wqnai8y9BOyINN38GovENE4/M0NU+3
	 6sKBLMuaR7WmFQQf/AB7u7vKCNJ2LdsaWUekIK2Nr+fI+d7is80YhisF1nZA4u+v4F6y0
	 0Uyv8G4IiLDyORI370Rr15gnXikEa90ywHzz2dSLr133r/bc2LFbIQ0r90RJJj2C3lGBw
	 +o/WLVMNTRIq1loWy1zms6eLJY08QZKe7zixVq38DcWC20CUED+95kTOvUs9hccQItA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979798;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=a0HHSpfrnwwHH7g+S8AxNrgUtNWf7Fcn6ynVoYQ9AW4=;
	b=aKNlupGIbVo8Zz3ui7UXqA2ihC7cbr6uPzGhaSAw7bAMIKxxXSa1KCn73L0sdY27Dd6F
	 x14/AEsPTjZJFz8eTbJfrHhMvOB8ks+o8iMTM7QGPme6x8qdJarl2Tux/1i2YaKbY4W7d
	 +dKlIXFv92mK5wotyFEhbOEvlaHcPLKf2LSow8WqzRX9B/BlQAxm1GElW+5E2nGym9P+P
	 3L4QH2hpgFHsYcypzF9cHFDklQGfuSdjJeJL5UcTbtKDo4vOIhrV0zTrMm9EtPeJyKH58
	 8QOyApXVsa4g3bVQX++FiLbWu+owvu3vTLLRWdEEX9wptbH1AoNhOqFrILhoRkXAcVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XT8mOLP+;
	arc=none smtp.remote-ip=91.218.175.188
Received: from mta0.migadu.com (out-188.mta0.migadu.com [91.218.175.188])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA92606A698
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 09:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEA92606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XT8mOLP+
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pBBlLHbXid1RRC07rSvAVZ2UkVviK5se67OMZFUtv98=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796979794; v=1; x=1797584594;
 b=XT8mOLP+xYL9BUN6br2rhLjPl/zqc06rg4JO3ZXp0mUCrbeLw/H/iLPBTtZvT6MHGAkfErJa
 Eyf+sLxpFOhKQdXGA+fh7jjwVNfHC+EprBa/L0RUII9JaImEiYGqwfJHj+5CJmNmWbcXJaMbQs7
 h6x+Oo9+KHOpEqsreRFUY8s8=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ccebcfd66a6fc730;
	Fri, 11 Dec 2026 09:03:14 +0000
X-Mizu-Trace-ID: ccebcfd66a6fc730
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Aveline Noir <jm5905938@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Yu Zhao <yuzhao@google.com>,
	Kairui Song <kasong@tencent.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Brian Geffon <bgeffon@google.com>,
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Steven Barrett <steven@liquorix.net>,
	Suleiman Souhlal <suleiman@google.com>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH] mm: multi-gen LRU: migrate every mm owner on memcg attach
Date: Fri, 11 Dec 2026 17:02:56 +0800
Message-Id: <20261211090256.3219912-1-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com>
References: <20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 2026/11/12 01:11, Aveline Noir wrote:
> When a task moves to another memcg, MGLRU should move the mm it owns to
> the new memcg's mm list.  mem_cgroup_lru_gen_attach() only checks the
> first thread-group leader in the taskset, though.  A taskset can have
> several processes, e.g., when +memory is enabled on a parent, or no
> leader at all if the leader has exited.  An mm missed this way stays on
> the old list, so the new memcg's aging doesn't walk it, and it keeps the
> old memcg alive after its memory controller is disabled.
>
> Check every task in the taskset instead.  Skip this when MGLRU doesn't
> walk page tables, since lru_gen_migrate_mm() does nothing then.
>
> This takes task_lock() for every task being moved.  Moving a 256-thread
> process via cgroup.procs got about 2.8 us (26%) slower in a QEMU/KVM
> microbenchmark.
>
> Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

Hi Aveline,

Sorry, I didn't notice you had already sent this, and I sent a patch
for the same issue:
https://lore.kernel.org/linux-mm/20261211071357.3145640-1-ridong.chen@linux.dev/

This patch looks good to me. The migration is not a hot path, so the
per-task task_lock() should be fine.

One more thing: this was the only user of
cgroup_taskset_for_each_leader(), so it can be removed from
include/linux/cgroup.h, along with its entry in .clang-format.

Feel free to add:

Reviewed-by: Ridong Chen <ridong.chen@linux.dev>

Thanks,
Ridong
