Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851923;
	b=HpnrO2Yea2KhRH/ebz3jcQUzG0iXMinLkGo31iV7Y7p2oKetqVQnljwEjXrYvf2csPw8
	 i9ZFLIaDApxgdeBv3wuaPed0fPnP4hT/eyhMXqsFrrZMRUFgaNdexoeeNlHdMbahxiMoE
	 xTO4QeaeqGb/VpJBfc3mTsOYQGwZYB1mvIFEKzBg2PfoZ5Ztqccts4EQsbh6yRpRQEh6u
	 Qw7dipHairL8ctZVJZUv4WKq16oU4dJkFmGy0m52xj79Hv4VgcOE3QnkwI8bA3PI/i/Cz
	 6cewZ9FwVyzTkO6wU1ohFt0KF5G7lP2CKi/JaJyPKh1SDR4oennBpRt9PWj5FRg051A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851923;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=8PeJ6Pc2cJ135JGo7uKkd/BcP4ytBYr2RQLhV1AhGQM=;
	b=avtpj+iY110MW6MxZjqP2QoP8pGRak6kZ1I3X2whq220edFJRDc46XCF56vbsuMdw6rC
	 iSPmY/TDwJwMgPnMDFOEYnBL++m0FCxsS7qUEeXSCrWS//TNWaO34gwObtGJxXwHuLF27
	 nelobdnA01egpFGluE7wq4kpH/KmVu82v5zjIrFxeuG9gg8n6Hy+ihF06k3+RBigG3Re3
	 JPmGSt0/GJv2Y9Z4htLCReJQkdHCBjZv/d4SwjmFDSUVSJQU4FIwJad5U5PafewmrpyWf
	 +k57tNV0mG5HLuz0JV5f/NsH8IVFjoxYeObaWcg3JwOqNxeOiWlpkjZ2fo/qsLjhmFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="XzZB4/gz";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D09606A31A
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 21:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6D09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XzZB4/gz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796851922;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8PeJ6Pc2cJ135JGo7uKkd/BcP4ytBYr2RQLhV1AhGQM=;
	b=XzZB4/gz7U34jijTuaLYzeVr+ThDPshrpyprde5RemyXB+DYzRC3J6Qo/Tb1WvvnyMGsfa
	wBW1dhWkYqTJSraqb49PLBSvfl4bHxfzRsrWxYmkydVINLEfEPUmnUcH8AoRDE5a8rIeUd
	0o1gFAm1Kf8UHUungxJllV6z/T5H8j0=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-691-GO32lL2wN3eACe5G7vpV3A-1; Wed,
 9 Dec 2026 21:31:57 +0000
X-MC-Unique: GO32lL2wN3eACe5G7vpV3A-1
X-Mimecast-MFC-AGG-ID: GO32lL2wN3eACe5G7vpV3A_1796851916
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 81EE918601DF;
	Wed,  9 Dec 2026 21:31:55 +0000 (UTC)
Received: from [100.91.18.181] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id B20EC1803A92;
	Wed,  9 Dec 2026 21:31:53 +0000 (UTC)
Message-ID: <6644d6ff-467a-47f9-aec4-1ba910934b3a@redhat.com>
Date: Wed, 9 Dec 2026 16:31:52 -0500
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
Subject: Re: [PATCH v8 14/14] cpuset: revive invalid local partitions like new
 ones
To: Ridong Chen <ridong.chen@linux.dev>, Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Guopeng Zhang <zhangguopeng@kylinos.cn>, Ridong Chen <chenridong@xiaomi.com>
References: <20261208112928.753766-1-ridong.chen@linux.dev>
 <20261208112928.753766-15-ridong.chen@linux.dev>
Content-Language: en-US
From: Waiman Long <longman@redhat.com>
In-Reply-To: <20261208112928.753766-15-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On 12/8/26 6:29 AM, Ridong Chen wrote:
> From: Ridong Chen <chenridong@xiaomi.com>
>
> An invalid local partition with an empty cpuset.cpus.exclusive has to
> pass an exclusivity check to become valid again: its cpuset.cpus must
> not overlap with the cpuset.cpus or cpuset.cpus.exclusive of any
> sibling. Creating a new local partition has no such check.
> local_partition_enable() just takes the CPUs not used exclusively by
> its siblings, as computed by compute_excpus(), and fails only if none
> is left.
>
> The check came with the CS_CPU_EXCLUSIVE flag, which used to be set on
> a partition root and required its cpuset.cpus not to overlap with any
> sibling, both when it was created and when it was revived. The flag was
> removed from v2 by commit 85ad3963de96 ("cgroup/cpuset: Remove
> CS_CPU_EXCLUSIVE handling code from v2"), so a new partition no longer
> has the check, but the revival path kept it.
>
> So a partition invalidated by CPU hotplug can stay invalid after its
> CPUs come back, while the same configuration could be created anew.
> For example, A1 and A2 are siblings under the root cgroup. A1 is a
> root partition with cpuset.cpus 4-5, an empty cpuset.cpus.exclusive
> and a task in it, and A2 is a member with cpuset.cpus 6:
>
>    # echo 0 > /sys/devices/system/cpu/cpu4/online
>    # echo 0 > /sys/devices/system/cpu/cpu5/online
>    A1: root invalid, cpuset.cpus.exclusive.effective is empty
>    # echo 4 > A2/cpuset.cpus.exclusive
>    # echo 1 > /sys/devices/system/cpu/cpu4/online
>    # echo 1 > /sys/devices/system/cpu/cpu5/online
>    A1: root invalid (Cpu list in cpuset.cpus not exclusive)
>
> A1 can't be revived, as its cpuset.cpus overlaps with the
> cpuset.cpus.exclusive of A2, though a new partition with the same
> cpuset.cpus would be created with CPU 5.
>
> The check is also done before the other checks, so it may report
> PERR_NOTEXCL while the partition can't be revived for another reason,
> e.g. PERR_NOCPUS.
>
> Drop the exclusivity check, so that an invalid partition is revived
> with the same rule as a new one, with the CPUs not used exclusively by
> its siblings. In the example, A1 becomes a valid partition of CPU 5
> when the CPUs come back, and A2 keeps CPU 4.
>
> With no check left, remove is_user_xcpus_exclusive() and
> cpusets_are_exclusive(). PERR_NOTEXCL is no longer reported, but is
> kept as its string is part of the user interface.
>
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>   kernel/cgroup/cpuset.c | 45 ------------------------------------------
>   1 file changed, 45 deletions(-)
>
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 0fb08ad3eb9b..92eb276c8e32 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -690,21 +690,6 @@ static inline bool xcpus_empty(struct cpuset *cs)
>   	       cpumask_empty(cs->exclusive_cpus);
>   }
>   
> -/*
> - * cpusets_are_exclusive() - check if two cpusets are exclusive
> - *
> - * Return true if exclusive, false if not
> - */
> -static inline bool cpusets_are_exclusive(struct cpuset *cs1, struct cpuset *cs2)
> -{
> -	struct cpumask *xcpus1 = user_xcpus(cs1);
> -	struct cpumask *xcpus2 = user_xcpus(cs2);
> -
> -	if (cpumask_intersects(xcpus1, xcpus2))
> -		return false;
> -	return true;
> -}
> -
>   /**
>    * cpus_excl_conflict - Check if two cpusets have exclusive CPU conflicts
>    * @trial:	the trial cpuset to be checked
> @@ -2132,38 +2117,8 @@ static int __local_partition_update(struct cpuset *cs, struct cpumask *xcpus,
>   	return PERR_NONE;
>   }
>   
> -static bool is_user_xcpus_exclusive(struct cpuset *cs)
> -{
> -	struct cpuset *parent = parent_cs(cs);
> -	struct cgroup_subsys_state *css;
> -	struct cpuset *child;
> -	bool exclusive = true;
> -
> -	rcu_read_lock();
> -	cpuset_for_each_child(child, css, parent) {
> -		if (child == cs)
> -			continue;
> -		if (!cpusets_are_exclusive(cs, child)) {
> -			exclusive = false;
> -			break;
> -		}
> -	}
> -	rcu_read_unlock();
> -	return exclusive;
> -}
> -
>   static int local_partition_update(struct cpuset *cs, struct tmpmasks *tmp)
>   {
> -	/*
> -	 * Reviving an invalid partition without cpuset.cpus.exclusive also
> -	 * requires its cpuset.cpus not to overlap with any sibling.
> -	 */
> -	if (is_partition_invalid(cs) && cpumask_empty(cs->exclusive_cpus) &&
> -	    is_partition_valid(parent_cs(cs)) && !is_user_xcpus_exclusive(cs)) {
> -		WRITE_ONCE(cs->prs_err, PERR_NOTEXCL);
> -		return PERR_NOTEXCL;
> -	}
> -
>   	compute_excpus(cs, tmp->new_cpus);
>   	return __local_partition_update(cs, NULL, tmp->new_cpus, tmp);
>   }

I have no objection to remove the exclusivity check. While at it, could 
you also remove the now  obsolete PERR_NOTEXCL error code and message?

Cheers,
Longman

