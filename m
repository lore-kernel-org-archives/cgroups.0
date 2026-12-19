Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673810;
	b=YUzHfOApmcpWnvN8xAbga3mbW8hSqYkiK4nxsSBoatc7AcDrWLS2HXwHNuZlN5SJgPXQ
	 3SYugdD7QehMzKeYYaNzaY29QLjRW0yUqAaK5eeEAIOi2L0jyWNrXnlwFnIJaALCUUCYq
	 mQnIx6bbG3fG626D22KeIkFb0j+6deydGvb82mT5vyy49nZdbqj9DotxgKv4Tnbw2mIGF
	 7FRNfRyLf6kjdypG7Z1YmwV1LpP6LGmeBW+Yi3t8hLQ3iC9hx6zk283xOi7lzosrKWHfU
	 L3zVFCZfnYMxF8NOM1pI1UNhVcJftYlw5VpbxB5kwOjujwAxmzISMHSndgh4ZDTm2Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673810;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2fXhCgfLjWgPWC+yPAO+Ox6fI6qyzU53sccYDtSICaE=;
	b=Os7vCTm4GRtkorWnpIx0QIE1aqB7HcDh/Qh7tLzzjq4WE9i/tPGdjW0paWYxQdFlIFZI
	 qYnMUESbVBNVcHhhkoyHXQy9zk78PXoY6u8GJ6v/9k1JC/r1a/ilsS11x52bu4b2WWDuQ
	 Kjls7DAsI7l3FrBudDZ5Tgd8EJN4hEsqMvGJ4J3fNGDpNFyimwbkXNw3ld4iJPkYt7xMm
	 Y+MdMk8eJtPx3nrak7IfQxQyq2rH+QyWcT20NheKdgAHctDl+1qY45GXoiU3tdHyMIEki
	 zKYLAqU1aajdAyZPyYxd/OyY6IUPBoqC3kdwWxIOfXtaKpVDXe2cnDnULmMFY7ZfUxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eggVAPRE;
	arc=none smtp.remote-ip=91.218.175.55
Received: from mta0.migadu.com (out-55.mta0.migadu.com [91.218.175.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365C7606A331
	for <cgroups@vger.kernel.org>; Sat, 19 Dec 2026 09:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365C7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eggVAPRE
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HUI4yeoZ+Bar9UE+PvZSVMsD6h8H9nfa0WWpArIQuto=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797673807; v=1; x=1798278607;
 b=eggVAPRE79B/RWrdvjVvRS62E2cZePx8e/L+8WxLeOZef53yupHldEGxQ/fYa6Ij3juYjeRi
 qitB3vClIdGGAtxD/tI6XZ/90mPjLb81SzfOAymTk9WqI5uphKQ0umaD6bwo1eOoeHShefusvIn
 sbNBSMbUivg+PiIc6KCwdVTU=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5cf07d62162be459;
	Sat, 19 Dec 2026 09:50:06 +0000
X-Mizu-Trace-ID: 5cf07d62162be459
X-Migadu-Flow: FLOW_OUT
Message-ID: <a3fa810e-c631-4557-8b5a-c084bbbcabd7@linux.dev>
Date: Sat, 19 Dec 2026 17:50:02 +0800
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
Subject: Re: [PATCH v4 0/2] cgroup/cpuset: Fix CPU retention during partition
 teardown
To: gregory.herrero@oracle.com, cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, longman@redhat.com,
 peterz@infradead.org
References: <cover.1797540207.git.gregory.herrero@oracle.com>
 <cover.1797622375.git.gregory.herrero@oracle.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <cover.1797622375.git.gregory.herrero@oracle.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/19/2026 3:45 AM, gregory.herrero@oracle.com wrote:
> From: Gregory Herrero <gregory.herrero@oracle.com>
> 
> Removing a cpuset partition can leave its CPUs reserved after rmdir()
> returns. This series fixes two ways that can happen.
> 
> The first patch preallocates the scratch masks needed to reset a
> partition. With failslab targeting the first scratch allocation,
> the parent's effective mask could still exclude the removed
> partition's CPUs.
> 
> The second patch prevents a concurrent write to cpuset.cpus.partition
> from promoting the cpuset back to a partition root after the reset.
> It records teardown under cpuset_mutex and rechecks the cpuset's
> state under that mutex during hotplug.
> 
> Changes in v4
> - Use lockdep_assert_cpuset_lock_held() in update_prstate(), as
>    suggested by Ridong Chen.
> - Separate CS_DYING from the user-configurable flags and document
>    when cpuset sets it.
> 
> Changes in v3
> - Use BUG_ON() for alloc_tmpmasks() in cpuset_init() to match the
>    surrounding allocations, as requested by Waiman Long.
> - Added Waiman Long's Reviewed-by tag to patch 2.
> 
> Changes in v2
> - Allocate the scratch masks in cpuset_init() using alloc_tmpmasks().
> - Change update_prstate() to return void.
> - Track teardown with a cpuset-private CS_DYING bit and recheck
>    online state under cpuset_mutex during hotplug.
> 
> I tested v4 in four-vCPU x86-64 guests. With both inline and
> off-stack cpumasks, racing writes against rmdir() passed 2,000
> iterations each for root and isolated partitions. The parent
> regained its CPUs after every removal. The off-stack build also
> passed 200 iterations of each type while a separate CPU was
> offlined and onlined 407 times.
> 
> In v2 testing, a 5 ms delay after the kill callback widened the race
> window. With only the allocation fix, the first iteration left a CPU
> reserved. With both patches, the test passed 100 iterations each
> for root and isolated partitions.
> 
> OpenAI Codex assisted with analysis, patch and changelog drafting,
> and the failslab and race tests. V2 incorporated feedback from
> Sashiko's review of v1.
> 
> Previous versions
> 
> https://lore.kernel.org/cgroups/cover.1797540207.git.gregory.herrero@oracle.com/
> https://lore.kernel.org/cgroups/cover.1797322208.git.gregory.herrero@oracle.com/
> https://lore.kernel.org/cgroups/20261214205302.12083-1-gregory.herrero@oracle.com/
> 
> Gregory Herrero (2):
>    cgroup/cpuset: Avoid allocating masks during partition teardown
>    cgroup/cpuset: Serialize partition reset against writers
> 
>   kernel/cgroup/cpuset-internal.h |  5 +++-
>   kernel/cgroup/cpuset.c          | 47 ++++++++++++++++++++-------------
>   2 files changed, 33 insertions(+), 19 deletions(-)
> 
> 
> base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0

Hi Gregory,

Please don't send a new series as a reply to the old thread. It makes the thread 
messy.

-- 
Best regards
Ridong

