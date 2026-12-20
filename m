Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804898;
	b=qeiFZweYSDIYiPu6o/WKLrQE81xnYWoCnZlyCDZqDxusppwjXLkQZ7XCSBFrAts7aZvB
	 7rWa5Ufaok1lxiLRZVO84rEPkNG39pbPVQhpxSnTb8EGVDy10xafgeNgh4ZZlvVgvmu0m
	 E4VBc6bHozvot6p8ZIGBsD/HkaR1HeU/4R3cs7pfxTy7d7Gxv3c/okxa2+nrDQYx2rALF
	 BHuWJUZTXRCEMwemL3GHyVuM5T5UCvVHWv16rKI810C+qtcckTlAm1G8q06t8q7Te7L3e
	 Fd7ZIU7WPUVuJUFBkgaRmbFoK0J9hjI8w/jZX3O3qfeWCAEkn1wNBRflYFs0W7NnvaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804898;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=YR+qJfRMD21wZlC44+vaDmVSl5+zlrYmXXH4pIBgxGo=;
	b=MsSBnpgnkgcfoXgxJYMWizp9e1zdAt8Y16eL+KeNccYRDBeDpxc2hNv8vM6vvzpDsl6Y
	 Cmy3ntceSE6yNbSj6ZbdmS6gChsd7M9zEjBZfQ4jOCrtKM0uppqQ//06dDm7dbJIx0EYh
	 /4sOZX6hUyAacrYz/Ru53J0pfDpsCrKvhuC3Qp/iXB/yldJZy5rHjvEWS6u3S7oUoiJH4
	 LiEGMOTz+rqg5d1hcCaGQzd0sPVITG7SVQ4JOXeNyNOIsB4A85SUSZ8v2FpbRSrs+hLdC
	 xmNrIeeOFQMsoqIuwx60IPL6zHwYvVgry2hPWJjHyPDWDvYacS32aHspyMLZNQ4hXOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KNqxG+hA;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E78606A31A
	for <cgroups@vger.kernel.org>; Sun, 20 Dec 2026 22:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E78606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KNqxG+hA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797804897;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YR+qJfRMD21wZlC44+vaDmVSl5+zlrYmXXH4pIBgxGo=;
	b=KNqxG+hA4aB/4ozoCtpfyA/GMFWV9kL+R2x00Nfmf5gt9nAlgrWzEH/U6AGBPtEZq8y1nR
	kAJYrGkoGJun2x+6ys3hhQJBkpI2BlX1ZGvrLvNvR26GdhQCJgpwQ7l1n9DNAwFPw7HYFe
	8E/SH3jY7o4wYR8F7qMNaP2RH0rqPFQ=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-614-_hVcIHg0NPSCQaKRKHh4wA-1; Sun,
 20 Dec 2026 22:14:52 +0000
X-MC-Unique: _hVcIHg0NPSCQaKRKHh4wA-1
X-Mimecast-MFC-AGG-ID: _hVcIHg0NPSCQaKRKHh4wA_1797804890
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 203041800480;
	Sun, 20 Dec 2026 22:14:50 +0000 (UTC)
Received: from [100.91.18.181] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id B38F0420;
	Sun, 20 Dec 2026 22:14:48 +0000 (UTC)
Message-ID: <6ea85978-e1bd-40de-8f5b-682660da93d3@redhat.com>
Date: Sun, 20 Dec 2026 17:14:47 -0500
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
To: Ridong Chen <ridong.chen@linux.dev>, gregory.herrero@oracle.com,
 cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, peterz@infradead.org
References: <cover.1797540207.git.gregory.herrero@oracle.com>
 <cover.1797622375.git.gregory.herrero@oracle.com>
 <20261218194531.43814-2-gregory.herrero@oracle.com>
 <6e60684d-efbb-42c1-b45e-c292062a38a9@linux.dev>
Content-Language: en-US
From: Waiman Long <longman@redhat.com>
In-Reply-To: <6e60684d-efbb-42c1-b45e-c292062a38a9@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On 12/19/26 4:38 AM, Ridong Chen wrote:
>
>
> On 12/19/2026 3:45 AM, gregory.herrero@oracle.com wrote:
>> From: Gregory Herrero <gregory.herrero@oracle.com>
>>
>> Commit a22b3d54de94 ("cgroup/cpuset: Fix race between newly created
>> partition and dying one") moved partition cleanup to css_killed().
>> cpuset_css_killed() resets the partition and releases cpuset_mutex
>> before cgroup core sets CSS_DYING.
>>
>> A write to cpuset.cpus.partition can acquire cpuset_mutex in that
>> window and promote the dying cpuset back to a partition root. The
>> offline callback no longer resets the partition, so its CPUs can
>> remain reserved after rmdir() returns.
>>
>> Set a cpuset-private CS_DYING bit after the reset and before releasing
>> cpuset_mutex. Writers check it under the same mutex through
>> is_cpuset_online(). Recheck it under cpuset_mutex during hotplug, as
>> the traversal can select a cpuset before teardown and acquire the
>> mutex afterward.
>>
>> OpenAI Codex assisted with the patch, changelog and race test.
>> Sashiko suggested tracking the dying state in cpuset's own flags.
>>
>> Fixes: a22b3d54de94 ("cgroup/cpuset: Fix race between newly created 
>> partition and dying one")
>> Cc: stable@vger.kernel.org
>> Reviewed-by: Waiman Long <longman@redhat.com>
>> Signed-off-by: Gregory Herrero <gregory.herrero@oracle.com>
> Hi Waiman, Gregory,
>
> While reviewing patch 2, I went back to commit a22b3d54de94
> ("cgroup/cpuset: Fix race between newly created partition and dying
> one") to see why the partition reset was moved to css_killed(). My
> understanding of the original race:
>
>     rmdir A (partition, owns CPUs 2-3)      write B/cpuset.cpus.partition
>     ---------------------------------- -----------------------------
>     kill_css(A)
>       A no longer counts as online
>     rmdir returns
>       (CPUs 2-3 still in subpartitions_cpus
>        and maybe isolated_cpus)
>                                             update_prstate(B, PRS_ROOT)
>                                               sibling scan skips dying A
>                                               -> B takes CPUs 2-3
>     ... RCU grace period ...
>     cpuset_css_offline(A)
>       update_prstate(A, 0)
>         removes CPUs 2-3 from
>         subpartitions_cpus/isolated_cpus,
>         although B now owns them
>                                             later: WARN in
> remote_partition_disable(),
>                                             subpartitions_cpus is empty
>
> The root problem is that B is allowed to become a partition with CPUs
> that are still allocated to another partition. a22b3d54de94 avoided it
> by resetting A earlier, from css_killed(). That left a window between
> css_killed() and CSS_DYING, so this series now adds CS_DYING and a
> recheck in hotplug to close it. Each fix adds more state to track.
>
> I think the check belongs to partition enablement instead: enabling a
> partition should fail if the requested CPUs overlap subpartitions_cpus
> or isolated_cpus, i.e. CPUs still owned by another partition, dying or
> not. For a nested local partition, the equivalent condition is that the
> requested active CPUs are still in the parent's effective_cpus.
> update_parent_effective_cpumask() already WARNs when that does not
> hold, so it could return PERR_NOCPUS instead.
>
> With that check, the reset can go back to cpuset_css_offline(), and
> cpuset no longer needs cpuset_css_killed() or CS_DYING. A write that
> slips in before CSS_DYING is set is undone by the reset in
> css_offline().
>
> We should not keep making this code more complex. Every new state and
> callback ordering we depend on is another place where a timing issue
> can hide, as this series shows. Moving cpuset off css_killed() also
> leaves the freezer as its only user. If the freezer can be handled
> another way, the css_killed() hook could be removed from cgroup core
> as well, which would simplify the framework.
>
> The cost is that creating a partition right after removing one that
> used the same CPUs fails with "CPUs busy" until the dying cpuset is
> offlined. That window is an RCU grace period and the failure is
> reported in cpuset.cpus.partition, so I think it is acceptable compared
> to the extra state we carry now.
>
> What do you think? If this sounds reasonable, I can prepare a patch on
> top of Gregory's patch 1.
>
Your proposed patch may cause a visible change in behavior. Right now, a 
user can remove a cgroup that is a partition root and reuses its 
exclusive CPUs to form another partition. With your change, the 2nd step 
may occasionally fail. So users have to add code to handle this. This is 
less user friendly and can be considered a regression. It is generally a 
good idea to simplify the code as long as it won't impact the user 
space. So I would still like to keep the cpuset_css_killed() method.

I don't remember exactly why CSS_DYING is set after the css_killed() 
method is called in kill_css_sync(). I probably want to make 
is_cpuset_online() still true when cpuset_css_killed() is invoked. This 
patch may be equivalent to set CSS_DYING first before calling the 
css_killed() method. So another way to do it without the new CS_DYING 
flag is to reverse the order in kill_css_sync(). Of course, we still 
need to run sufficient tests to ensure that it won't have undesirable 
consequences.

I do think it is a good safety measure to disallow partition enablement 
if the exclusive CPUs are also in subpartitions_cpus. I think we are 
already doing that in some cases, but probably not in all possible 
cases. I will certainly support that kind of changes.

Cheers,
Longman

