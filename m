Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539974;
	b=R8WNTPuCyl0Li5Ww7eqC31g2DO7sLPNNCrqKXlxAde8JwBaQC3Fio7QqbVMFNjJnTIIl
	 1z3QwTHUp/0jEJ9lYNxfHExnHUlqQtWUEJECPMk97RQsKbhlMLzqF7Ku51xV1w7cSa6sV
	 9rsgbgBW6eSG/hZ4JiIBnIoXJD0LWJSsldGefv28M8neAE0XWqnIDuBG0AZ7T1PYLal4n
	 +BFDEjm2xRqvVkY2f413Y8wxgFY5V0HblDinm+LRyzY+VSvJeDgvlF23/aHcLakoJvd1p
	 s54bLCWwb0KgR6gsuMnTIxEg4AIvwL0A7fD3YuA4gk6TRfz0YY94yu/PCwLN8WCSg/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539974;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=OsaPbTXusKrhkeI8wvzo9DWgSAkIsqwKwFKGH0az0Fk=;
	b=hYKobN/J0Jb+S6CLoDpnBRJFq0C2ptFjWdGnRu0GAJ+kqyFO8ntaX+JgKlMIZ3oAjF8M
	 xHTah0cXk0hoX1AA5PUPqgg5Ey0gb5RKOcMPEMqSauL1zptDcyGic2NYcWhBTBkJJqjEZ
	 VirZAiXKAqt8Q6JG6yIQPJkjOX+1yNvl5PGTn1Gzc/eVdjqdOyFsaLZrxXE10Yx9EvwtS
	 3zK7SBEzcUegBwpgHFdZqpJKszpBA6OOjmNnrOtF9shyl5Vz9zNi6fhIUg0A4Z0LPjvXs
	 h+4dmf+J7ehNUiSh+FARc2CRvFpiBS4lUQgAoUHeFy6ldKoHWROMTl3TNQ4nBxOp6QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KiXekANx;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33CE7606A31D
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 20:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33CE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KiXekANx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797539973;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OsaPbTXusKrhkeI8wvzo9DWgSAkIsqwKwFKGH0az0Fk=;
	b=KiXekANxGSGvF6hQ6xXwo5kMcyRXGlq1Oju1neO7OFBNMEa35uqaOqmotyNDqflWS8gBBM
	Ii9gAOcYc8Jvx4gg9YA7CmGWBqHjRqMY69cs0E/GcFP14l54Y9ZPd8pfFa+X85HcmB+AkS
	YgAp5tGR8icxhYOVOg52yGXNMkxjl/8=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-7-ZdQ2I-wnOs6QkB6Ut5tGww-1; Thu,
 17 Dec 2026 20:39:31 +0000
X-MC-Unique: ZdQ2I-wnOs6QkB6Ut5tGww-1
X-Mimecast-MFC-AGG-ID: ZdQ2I-wnOs6QkB6Ut5tGww_1797539968
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2E0C519541B1;
	Thu, 17 Dec 2026 20:39:28 +0000 (UTC)
Received: from [100.91.18.181] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id ABB0A30000E7;
	Thu, 17 Dec 2026 20:39:26 +0000 (UTC)
Message-ID: <9f8d902c-cd9f-46f1-a376-71e161c771cf@redhat.com>
Date: Thu, 17 Dec 2026 15:39:25 -0500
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
Subject: Re: [PATCH v2 2/2] cgroup/cpuset: Serialize partition reset against
 writers
To: gregory.herrero@oracle.com, cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 ridong.chen@linux.dev, peterz@infradead.org
References: <20261214205302.12083-1-gregory.herrero@oracle.com>
 <cover.1797322208.git.gregory.herrero@oracle.com>
 <0c7868472c0434928baa08f637a0819dad83498c.1797322208.git.gregory.herrero@oracle.com>
Content-Language: en-US
From: Waiman Long <longman@redhat.com>
In-Reply-To: <0c7868472c0434928baa08f637a0819dad83498c.1797322208.git.gregory.herrero@oracle.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

On 12/15/26 3:11 AM, gregory.herrero@oracle.com wrote:
> From: Gregory Herrero <gregory.herrero@oracle.com>
>
> Commit a22b3d54de94 ("cgroup/cpuset: Fix race between newly created
> partition and dying one") moved partition cleanup to css_killed().
> cpuset_css_killed() resets the partition and releases cpuset_mutex
> before cgroup core sets CSS_DYING.
>
> A write to cpuset.cpus.partition can acquire cpuset_mutex in that
> window and promote the dying cpuset back to a partition root. The
> offline callback no longer resets the partition, so its CPUs can
> remain reserved after rmdir() returns.
>
> Set a cpuset-private CS_DYING bit after the reset and before releasing
> cpuset_mutex. Writers check it under the same mutex through
> is_cpuset_online(). Recheck it under cpuset_mutex during hotplug, as
> the traversal can select a cpuset before teardown and acquire the
> mutex afterward.
>
> OpenAI Codex assisted with the patch, changelog and race test.
> Sashiko suggested tracking the dying state in cpuset's own flags.
>
> Fixes: a22b3d54de94 ("cgroup/cpuset: Fix race between newly created partition and dying one")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gregory Herrero <gregory.herrero@oracle.com>
> ---
>   kernel/cgroup/cpuset-internal.h | 3 ++-
>   kernel/cgroup/cpuset.c          | 5 +++++
>   2 files changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/kernel/cgroup/cpuset-internal.h b/kernel/cgroup/cpuset-internal.h
> index 1ba94ffaff9d..8e3f7b69897f 100644
> --- a/kernel/cgroup/cpuset-internal.h
> +++ b/kernel/cgroup/cpuset-internal.h
> @@ -47,6 +47,7 @@ typedef enum {
>   	CS_SCHED_LOAD_BALANCE,
>   	CS_SPREAD_PAGE,
>   	CS_SPREAD_SLAB,
> +	CS_DYING,
>   } cpuset_flagbits_t;
>   
>   /* The various types of files and directories in a cpuset file system */
> @@ -218,7 +219,7 @@ static inline struct cpuset *parent_cs(struct cpuset *cs)
>   /* convenient tests for these bits */
>   static inline bool is_cpuset_online(struct cpuset *cs)
>   {
> -	return css_is_online(&cs->css) && !css_is_dying(&cs->css);
> +	return !test_bit(CS_DYING, &cs->flags) && css_is_online(&cs->css);
>   }
>   
>   static inline int is_cpu_exclusive(const struct cpuset *cs)
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 2ebc1b38cc0c..e4b1b010d252 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -3754,6 +3754,8 @@ static void cpuset_css_killed(struct cgroup_subsys_state *css)
>   	/* Reset valid partition back to member */
>   	if (is_partition_valid(cs))
>   		update_prstate(cs, PRS_MEMBER);
> +
> +	set_bit(CS_DYING, &cs->flags);
>   	cpuset_update_sd_hk_unlock();
>   }
>   
> @@ -3996,6 +3998,9 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
>   	struct cpuset *parent;
>   
>   	wait_attach_done_lock();
> +	if (!is_cpuset_online(cs))
> +		goto unlock;
> +
>   	parent = parent_cs(cs);
>   	compute_effective_cpumask(&new_cpus, cs, parent);
>   	compute_effective_nodemask(&new_mems, cs, parent);
Reviewed-by: Waiman Long <longman@redhat.com>

