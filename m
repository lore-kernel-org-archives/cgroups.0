Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093526;
	b=tkFr7q8NvvgJVjsSxZQU/85zrg+KtjJlc1+x6ganpZyspiadxbV5SIyQ7RqJl89z2EkP
	 MOnr1P1x26CugcWZz7olIBpR1CrveyEvfiFnjlUQvbHwQB1ITWO/+GfXVc4hai3rkMOWp
	 FEr8L4kp2gEffNbJWnUkxRT1SBNLGJxrAFxTq47m+YiCpc8twd5dmVC/BFEbBlgqAiWBF
	 vRXBsNMwbhlrt57R7jWYEdiujV3MFnAw8dPmCN2QYuJ+xjlu5W6a8Z2hTi0eUrEK+GvQj
	 QQdqJKH7Q1/Wd/OvGjvBF2Atr62+J9UmjmOpOmAZo3Hul3bAJcTzZXIMjqRdGfz9yZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093526;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RuikMftlR/mskphUSVhfzRRFxwNmISL8g8BQG5MfmSM=;
	b=LmyNfc6Kqa4IvfEHTy8s5lJ0gTUaAahytVwOEbKI0dT7940etoquC15GlrdppCJyaZuQ
	 Gt28FMumCcNJDrw5u38OwWDjZCT3PY6asMHJVuyyh1XNqcnqze06Wdb5Wln9JHvMEP1Je
	 LA/fmQb0qWmptlB42APPfnhv8nI1MBbaaNu4sARMbMdp8+1UnSFi/DPT/VMBuUW/7r4Ur
	 8UurTl9VtxwBYXaesdX6Qw0oXMCNLygOMo4trH0BfTbBGph/hYkCukcxUxcnb9ECl/l5m
	 GUqaH1iw7g4JtKpRcp9y9QqtP6EyDsCttfwsRI5c8q2STdjKQAaZ6QdbpbViHKiNuFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dGZddRWL;
	arc=none smtp.remote-ip=95.215.58.164
Received: from out-164.mta1.migadu.com (out-164.mta1.migadu.com [95.215.58.164])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E701606A31A
	for <cgroups@vger.kernel.org>; Thu, 24 Dec 2026 06:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E701606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dGZddRWL
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=5uAAUCql4U05JY61ZGW+iF/oUn8B4ySSC+QWEj8HOqU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798093523; v=1; x=1798698323;
 b=dGZddRWLUrlJzzhvI5TDUXvaWvmYfV3ak6oCeLhJcab3akQ1Eb3EpocLNzP5P3vOIWaUjLOb
 GMMZPUma7bff8/W/lUiW09KzgwuJOHjaEcZswHN+QklcHQyFJ8V2/ueIJgyRpmCF0Vb4Sc9bPr9
 VTbzHRQvCWjxnYAOHtCO4PJU=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b53c88cc731f39af;
	Thu, 24 Dec 2026 06:25:21 +0000
X-Mizu-Trace-ID: b53c88cc731f39af
X-Migadu-Flow: FLOW_OUT
Message-ID: <b9b25f3f-49d5-44cd-bb05-db71ca865db6@linux.dev>
Date: Thu, 24 Dec 2026 14:25:12 +0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH -next v2] mm: let mem_cgroup_get_nr_swap_pages() accept a
 NULL memcg
To: Jinjie Ruan <ruanjinjie@huawei.com>, hannes@cmpxchg.org,
 mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev,
 muchun.song@linux.dev, harry@kernel.org, akpm@linux-foundation.org,
 kasong@tencent.com, baohua@kernel.org, axelrasmussen@google.com,
 baoquan.he@linux.dev, baolin.wang@linux.alibaba.com,
 cgroups@vger.kernel.org, linux-mm@kvack.org
References: <20261224034938.2193023-1-ruanjinjie@huawei.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261224034938.2193023-1-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/24/26 11:49 AM, Jinjie Ruan wrote:
> can_reclaim_anon_pages() duplicates the swap-space check for memcg and
> global reclaim, branching on whether the memcg pointer is NULL only to
> pick between mem_cgroup_get_nr_swap_pages() and get_nr_swap_pages().
> 
> Make mem_cgroup_get_nr_swap_pages() return the global swap space when
> passed a NULL memcg, and drop the branch. Callers like get_swappiness()
> and workingset_refault() already pass a memcg that may be NULL when
> memcg accounting is disabled, so this also makes that contract explicit.
> 
> Suggested-by: Barry Song <baohua@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
> v2:
>   - Drop unnecessary layer of abstraction, and instead make
>     mem_cgroup_get_nr_swap_pages() return the global swap space for
>     a NULL memcg (Barry Song)
> ---
>   mm/memcontrol.c |  3 +++
>   mm/vmscan.c     | 26 ++++++++------------------
>   2 files changed, 11 insertions(+), 18 deletions(-)

LGTM, so:

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi
