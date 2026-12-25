Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.249
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165041;
	b=H4JHktdtqGyzIsVpuwjHN8V/uLSfjmbWIyDQlMhjybGRF58NLQuZ9q2S/xk7b2c10z7/
	 FFUqfkYU7d3voXQOn53YQsPDk/8JZoak/1okfNK8KiVI5Qkv+k6xMzZ3oBvrUejvK4kBw
	 f96H6Vz2XPR6h+mTQbwxpOnAiLxXzVX8WgBzUE4B9BQCUJ3YB1gf+RlobKXQW3JociVEX
	 GpagrF1Cb1bf4VQMGo9oabmp+lUQY+so2Di482Y/xWkUEOHkxUu0/Y2cNHnSXGikUbj9n
	 zTq+fYKj1DHHBaOeyI1yCZPHYLyPEFwm68cytbj6AxmAoW0CMR+rmBawioAuc7nPSRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165041;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LKFI+oKfBG8ohKwnNUODCzS9N3zoIVPRxNzy1ktsnmc=;
	b=MmMCTUtd0y8jO+0yli9TeqTeEfSdSF8HiBG/V9O5Muz+YWFb4rVQd4pDiCIL6GC/ETVJ
	 fqRoMuoktfGQXIZojI0ZOVfrYuy3HFuTmrmBcBntcmrrqHJuU+faiSkg/+Re3CGlNIw4/
	 ZYbUoRDhxhsG1cLnN/yaqXIq6AZowgzGUuQNqZbAhCJSuZwzpU96RiWTcVlmVj2KSPAy8
	 AHQpiyX+J78u0kTur0mMLmJqCdFoMP3b2ndQNuXZukJkOiaDlosf9k76VSKipLO7Ff/Ce
	 vHBgVRQD04udWsOpYmchaCjUNzSCLynkoFs+K1eULK+SCXiR46EpalimuVISli1OHuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fV9CnRKS;
	arc=none smtp.remote-ip=91.218.175.249
Received: from out-249.mta0.migadu.com (out-249.mta0.migadu.com [91.218.175.249])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37654606A31A
	for <cgroups@vger.kernel.org>; Fri, 25 Dec 2026 02:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37654606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fV9CnRKS
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wbVgmb8VuZn8Z3r/XnCmdFrK7bRYTwFx4NXohpVpGvA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798165038; v=1; x=1798769838;
 b=fV9CnRKSGhrGO62zWsxNQw+98InPMtelu/whjSisIc1MWdnooPKGLmo3rsaBbPPV43fkiNZj
 C7LSWamy2XCvbcUTxebg2K2z6EGW8U+sRAzXKKkdCUTQ/0H16OUbaO7JcC9leuSZRx3YIEItaaO
 t/NST/PKC3d2T7uocfDEawX4=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9825c7a9438df231;
	Fri, 25 Dec 2026 02:17:18 +0000
X-Mizu-Trace-ID: 9825c7a9438df231
X-Migadu-Flow: FLOW_OUT
Message-ID: <eb1c669c-a099-456d-9e86-3f06bdf2d5c8@linux.dev>
Date: Fri, 25 Dec 2026 10:17:12 +0800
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
Subject: Re: [PATCH v4 2/2] cgroup/cpuset: Serialize partition reset against
 writers
To: Waiman Long <longman@redhat.com>, gregory.herrero@oracle.com,
 cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, peterz@infradead.org
References: <cover.1797540207.git.gregory.herrero@oracle.com>
 <cover.1797622375.git.gregory.herrero@oracle.com>
 <20261218194531.43814-2-gregory.herrero@oracle.com>
 <6e60684d-efbb-42c1-b45e-c292062a38a9@linux.dev>
 <6ea85978-e1bd-40de-8f5b-682660da93d3@redhat.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <6ea85978-e1bd-40de-8f5b-682660da93d3@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/21/2026 6:14 AM, Waiman Long wrote:
> On 12/19/26 4:38 AM, Ridong Chen wrote:
>>
>>
>> On 12/19/2026 3:45 AM, gregory.herrero@oracle.com wrote:
>>> From: Gregory Herrero <gregory.herrero@oracle.com>
>>>
>>> Commit a22b3d54de94 ("cgroup/cpuset: Fix race between newly created
>>> partition and dying one") moved partition cleanup to css_killed().
>>> cpuset_css_killed() resets the partition and releases cpuset_mutex
>>> before cgroup core sets CSS_DYING.
>>>
>>> A write to cpuset.cpus.partition can acquire cpuset_mutex in that
>>> window and promote the dying cpuset back to a partition root. The
>>> offline callback no longer resets the partition, so its CPUs can
>>> remain reserved after rmdir() returns.
>>>
>>> Set a cpuset-private CS_DYING bit after the reset and before releasing
>>> cpuset_mutex. Writers check it under the same mutex through
>>> is_cpuset_online(). Recheck it under cpuset_mutex during hotplug, as
>>> the traversal can select a cpuset before teardown and acquire the
>>> mutex afterward.
>>>
>>> OpenAI Codex assisted with the patch, changelog and race test.
>>> Sashiko suggested tracking the dying state in cpuset's own flags.
>>>
>>> Fixes: a22b3d54de94 ("cgroup/cpuset: Fix race between newly created partition 
>>> and dying one")
>>> Cc: stable@vger.kernel.org
>>> Reviewed-by: Waiman Long <longman@redhat.com>
>>> Signed-off-by: Gregory Herrero <gregory.herrero@oracle.com>
>> Hi Waiman, Gregory,
>>
>> While reviewing patch 2, I went back to commit a22b3d54de94
>> ("cgroup/cpuset: Fix race between newly created partition and dying
>> one") to see why the partition reset was moved to css_killed(). My
>> understanding of the original race:
>>
>>     rmdir A (partition, owns CPUs 2-3)      write B/cpuset.cpus.partition
>>     ---------------------------------- -----------------------------
>>     kill_css(A)
>>       A no longer counts as online
>>     rmdir returns
>>       (CPUs 2-3 still in subpartitions_cpus
>>        and maybe isolated_cpus)
>>                                             update_prstate(B, PRS_ROOT)
>>                                               sibling scan skips dying A
>>                                               -> B takes CPUs 2-3
>>     ... RCU grace period ...
>>     cpuset_css_offline(A)
>>       update_prstate(A, 0)
>>         removes CPUs 2-3 from
>>         subpartitions_cpus/isolated_cpus,
>>         although B now owns them
>>                                             later: WARN in
>> remote_partition_disable(),
>>                                             subpartitions_cpus is empty
>>
>> The root problem is that B is allowed to become a partition with CPUs
>> that are still allocated to another partition. a22b3d54de94 avoided it
>> by resetting A earlier, from css_killed(). That left a window between
>> css_killed() and CSS_DYING, so this series now adds CS_DYING and a
>> recheck in hotplug to close it. Each fix adds more state to track.
>>
>> I think the check belongs to partition enablement instead: enabling a
>> partition should fail if the requested CPUs overlap subpartitions_cpus
>> or isolated_cpus, i.e. CPUs still owned by another partition, dying or
>> not. For a nested local partition, the equivalent condition is that the
>> requested active CPUs are still in the parent's effective_cpus.
>> update_parent_effective_cpumask() already WARNs when that does not
>> hold, so it could return PERR_NOCPUS instead.
>>
>> With that check, the reset can go back to cpuset_css_offline(), and
>> cpuset no longer needs cpuset_css_killed() or CS_DYING. A write that
>> slips in before CSS_DYING is set is undone by the reset in
>> css_offline().
>>
>> We should not keep making this code more complex. Every new state and
>> callback ordering we depend on is another place where a timing issue
>> can hide, as this series shows. Moving cpuset off css_killed() also
>> leaves the freezer as its only user. If the freezer can be handled
>> another way, the css_killed() hook could be removed from cgroup core
>> as well, which would simplify the framework.
>>
>> The cost is that creating a partition right after removing one that
>> used the same CPUs fails with "CPUs busy" until the dying cpuset is
>> offlined. That window is an RCU grace period and the failure is
>> reported in cpuset.cpus.partition, so I think it is acceptable compared
>> to the extra state we carry now.
>>
>> What do you think? If this sounds reasonable, I can prepare a patch on
>> top of Gregory's patch 1.
>>

Hi Longman, Gregory,

> Your proposed patch may cause a visible change in behavior. Right now, a user 
> can remove a cgroup that is a partition root and reuses its exclusive CPUs to 
> form another partition. With your change, the 2nd step may occasionally fail. So 
> users have to add code to handle this. This is less user friendly and can be 
> considered a regression. It is generally a good idea to simplify the code as 
> long as it won't impact the user space. So I would still like to keep the 
> cpuset_css_killed() method.
> 

Thanks for the explanation. The user-visible behavior change makes
sense, so let's keep cpuset_css_killed() and I'll drop the refactor
proposal.

> I don't remember exactly why CSS_DYING is set after the css_killed() method is 
> called in kill_css_sync(). I probably want to make is_cpuset_online() still true 
> when cpuset_css_killed() is invoked. This patch may be equivalent to set 
> CSS_DYING first before calling the css_killed() method. So another way to do it 
> without the new CS_DYING flag is to reverse the order in kill_css_sync(). Of 
> course, we still need to run sufficient tests to ensure that it won't have 
> undesirable consequences.
> 

On Longman's suggestion of reversing the order in kill_css_sync()
(setting CSS_DYING before calling css_killed()): Gregory, if you're
willing, please feel free to try that in this series instead of
adding the new CS_DYING flag; it would need some testing since it
changes cgroup core ordering for all subsystems. If you'd rather not,
just keep the current patch as is. Feel free to add:

Reviewed-by: Ridong Chen <ridong.chen@linux.dev>

> I do think it is a good safety measure to disallow partition enablement if the 
> exclusive CPUs are also in subpartitions_cpus. I think we are already doing that 
> in some cases, but probably not in all possible cases. I will certainly support 
> that kind of changes.
> 
> Cheers,
> Longman

-- 
Best regards
Ridong

