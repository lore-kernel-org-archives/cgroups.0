Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790489;
	b=icorGkBjm4E2tebLeBCGfLFyqG3SC6i/qJk093Dyzn5vXs8xZja1Argga4XUs+2GWO3h
	 +t/kXKTit1ZBsFLT2pEszvVTkFma1TF8vYZA3Iggrm92N4FgQJWlD/1FkG5KrQUBz8NkB
	 +Lf5GTLM9B9KVHrxLZIjRIRA+xhZie4rOGq0njUN0C+c6MBHGnvQXiR7b8wBYk6wco/Iz
	 yd6D/QV8lY9gNEYDMeboj0nV1T0Z+Rw6kdPMPgctSe8pFv2lFfjZCgyiYo/gl3LFFHGKE
	 +rR1Sxtum+wjWupvk11Ozq07gjTesydBxl9emiZBfPxBnBRHvVaTKaF8BX7OHAYZ55Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790489;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=awB/Rj8oZ7PYraHIo7AFSWuXOi5FfqA78MGEw3WDMw8=;
	b=uvb3WcTvEYykgXj7fhqGFYElhT0R1shY0HXRbAK+YsodqCefbrOYXQju92thoBkjQHfl
	 sUfSGrl8IswbIc2tVZsIvOTBS5JL6y6FjuUcnUUYruUL8IL0T40iR/4XjRuMVKZIPTGAX
	 iBVAHn3LplNASgvMBniDxV4DQfYXq9Je71+b3LrVIO3Ith3fxvUocVwCFIELANI9guHID
	 Mqi97ss6Q7yvI7zIc+Zq4stz4Yh9qypzPP+23TiIC+XhoG5PNZIAUsRJZIBpLvUPMnyS9
	 6WuLFu0pC9VrOsnSuYK5EZIJWPstwi8HgAQGG5m6ZeJY7Gigsvlwjs/OhooQTG8yn6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RvB999Ij;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC73A606A32D
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 04:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC73A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RvB999Ij
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796790489;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=awB/Rj8oZ7PYraHIo7AFSWuXOi5FfqA78MGEw3WDMw8=;
	b=RvB999Ijf8DOe12rUV1hjGXzxgMKBzodrDj1O6JieW+VTytETgeo9FoRS9lTkbeWonhfW3
	su0O0mfhutYwkLUra6NXf8UErOR2a9/V5eVAEBtbyXR9hRP4rJRWGPZEnKq1GobcJxZMcN
	ItbNZsk43w6+27DJU7aCyPBlXkEvdv8=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-395-JZf6N8A0NQahu119DWvPMA-1; Wed,
 9 Dec 2026 04:28:02 +0000
X-MC-Unique: JZf6N8A0NQahu119DWvPMA-1
X-Mimecast-MFC-AGG-ID: JZf6N8A0NQahu119DWvPMA_1796790481
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 48C44192FDF4;
	Wed,  9 Dec 2026 04:28:00 +0000 (UTC)
Received: from [100.91.18.181] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 3F74418004F8;
	Wed,  9 Dec 2026 04:27:56 +0000 (UTC)
Message-ID: <3d12d89c-48c9-4473-90da-2fad1b065efd@redhat.com>
Date: Tue, 8 Dec 2026 23:27:55 -0500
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
Subject: Re: [PATCH v8 02/14] cpuset: introduce partition_disable()
To: Ridong Chen <ridong.chen@linux.dev>, Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Guopeng Zhang <zhangguopeng@kylinos.cn>, Ridong Chen <chenridong@xiaomi.com>
References: <20261208112928.753766-1-ridong.chen@linux.dev>
 <20261208112928.753766-3-ridong.chen@linux.dev>
Content-Language: en-US
From: Waiman Long <longman@redhat.com>
In-Reply-To: <20261208112928.753766-3-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93


On 12/8/26 6:29 AM, Ridong Chen wrote:
> From: Ridong Chen <chenridong@xiaomi.com>
>
> Add partition_disable() to consolidate updates to key cpuset structures
> during partition disablement, including:
> 1. remote_partition
> 2. effective_xcpus
> 3. partition_root_state
> 4. prs_err
>
> Key operations performed:
> 1. Cleaning up remote_partition
> 2. Removing exclusive CPUs via partition_xcpus_del()
> 3. Recomputing effective exclusive CPUs mask
> 4. Updating partition state and error status
> 5. Triggering scheduler domain rebuilds for a valid partition
> 6. Sending partition change notifications
> 7. Propagating the change of the parent's effective_cpus
>
> Only the CPUs actually granted by the parent are given back, as the
> parent may have shrunk. An invalid partition, or a partition under an
> invalid parent, has already given back its exclusive CPUs, so there is
> nothing to delete. A remote partition gets its CPUs from top_cpuset,
> which owns all the CPUs.
>
> effective_xcpus is only recomputed when exclusive_cpus is set. With an
> empty exclusive_cpus, it is cleared by reset_partition_data() right
> after, so the sibling scan in compute_excpus() would be wasted work
> under callback_lock.
>
> The parent is derived from @cs, top_cpuset for a remote partition.
> When CPUs are given back, the change of the parent's effective_cpus is
> propagated to the tasks of the parent and to its other children. A
> member or an invalid partition only has its state updated, so that all
> the callers can call partition_disable() directly.
>
> The walk from top_cpuset may reach a remote partition being disabled
> and reset its prs_err, so prs_err is set again after the propagation,
> and the change is notified at the end with the final state.
>
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>   kernel/cgroup/cpuset.c | 65 ++++++++++++++++++++++++++++++++++++++++++
>   1 file changed, 65 insertions(+)
>
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 503a8fdb32f5..c217520c0a90 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -1775,6 +1775,71 @@ static void __maybe_unused partition_enable(struct cpuset *cs, struct cpuset *pa
>   	notify_partition_change(cs, old_prs);
>   }
>   
> +/**
> + * partition_disable - Disable partition root state for a cpuset
> + * @cs: The cpuset to disable partition for
> + * @new_prs: New partition root state (should be non-positive)
> + * @prs_err: Error code to set if disabling due to validation failure
> + * @tmp: Temporary masks
> + *
> + * A valid partition gives its CPUs back to its parent (top_cpuset for a
> + * remote partition), and the change is propagated down the hierarchy.
> + */
> +static void __maybe_unused partition_disable(struct cpuset *cs, int new_prs,
> +					     enum prs_errcode prs_err,
> +					     struct tmpmasks *tmp)
> +{
> +	struct cpuset *parent = is_remote_partition(cs) ? NULL : parent_cs(cs);
> +	int old_prs = cs->partition_root_state;
> +	bool changed = false;
> +
> +	lockdep_assert_cpuset_lock_held();
> +	WARN_ON_ONCE(new_prs > 0);
> +	WARN_ON_ONCE(!cpuset_v2());
> +	/*
> +	 * When a CPU is offlined, top_cpuset may end up with no available CPUs,
> +	 * which should clear subpartitions_cpus. We should not emit a warning for this
> +	 * scenario: the hierarchy is updated from top to bottom, so subpartitions_cpus
> +	 * may already be cleared when disabling a remote partition.
> +	 */
> +	if (!parent)
> +		WARN_ON_ONCE(!cpumask_subset(cs->effective_xcpus, subpartitions_cpus) &&
> +			     !cpumask_empty(subpartitions_cpus));
To properly address this unexpected warning problem, we can set a 
special flag when the subpartitions_cpus is cleared in this case. This 
special flag can be checked as a condition within the WARN() and the 
flag will be cleared at the end of cpuset_handle_hotplug(). That can be 
done as a follow up patch.
> +
> +	spin_lock_irq(&callback_lock);
> +	cs->remote_partition = false;
> +	/* Only give back the CPUs granted by a valid parent, it may have shrunk */
> +	if (is_partition_valid(cs) && (!parent || is_partition_valid(parent))) {
> +		if (parent)
> +			cpumask_and(cs->effective_xcpus, cs->effective_xcpus,
> +				    parent->effective_xcpus);
> +		changed = !cpumask_empty(cs->effective_xcpus);

The variable name "changed" is a bit ambiguous about its true purpose. 
Maybe you can change it to a more meaningful name like "parent_changed".

Cheers,
Longman

