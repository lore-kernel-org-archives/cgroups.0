Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853037;
	b=N6TzYD3CdTqEQGA0pAwaMpfDQy6Ymh6YS+GLkUrQRfXrqOI1wXOXXuPDzhbzycrGhibW
	 lB8yOsgiSaoZDcGIcD44BZevrLUIjco4iqf8rvVCKvALClJDRktC8Hy2iBI94iBL5BySD
	 JGvtTAu0aCmMHKm32xLB5qvat4tdpkZBqNAe/nHupyo9yVTfeNAv1I9FoimtInSVW0XRh
	 EY+cv6mwxJUM3TywbxcEErQRSRAB+uTN9JxJ4waz4fAgSQatFIulRUcljO6Pvxv3h7DdZ
	 r9Odfs4HVV0eLsMKC8i+PWEyepF6HFXbbWl4/RpGOLn6DFYsGFelWguC02FKqx0wjYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853037;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=nBX7UjoXJePfkPwyPBe89UY8KzY5HC+j+u43FnUxJ40=;
	b=2xlGJGTafgLD1G/PGOBMW1jGIVWz+4ma6nGVbsyb50utz62DYYiTS7kFm2HqgbMuaFvE
	 kiOhh37xoSnQh2anT2mrut/hVSnz2Uz+P096Z+gGi6Pflv+Hebz4z/JM7k6hGeoERL44g
	 exXU2PZHkRHbc04LURcNmGRQ6hHmJ4Im5iCziYRJr0PWv8B9Qhd+8glN90PuaL+POHBVg
	 5xBKLsQshtrCDdgSA8F2vyS1cH2prM+PfjCLtnOXZgNzW1t3BJCV3eW0L+e4UQ9wpHx8w
	 TVK+fVH9C5H2AnQ+X+qLKkfTt7CfomZ6OQMV4CO8eZR8SCah3mqjfoyxCalKqSN2Dtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JO3n9Djv;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D5D606A327
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 21:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D5D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JO3n9Djv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796853036;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nBX7UjoXJePfkPwyPBe89UY8KzY5HC+j+u43FnUxJ40=;
	b=JO3n9DjvCbnS8zcJ/Q6Sjk/NPPgmTZPekTSCDH5sEpTeVqrmV74IYM9ty8sYnegClAd6nI
	XdCVX8v+a0qauBvXzOtktE8/2bXbh07p1WuQu7vTakyWp/eGISlqHpMKySYUO+luiFo/Wy
	TBXauhSrrB5jcg+JzzTGaHw8lsdaNUU=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-56-kSIhUuvePomsZO7qK8tvVw-1; Wed,
 9 Dec 2026 21:50:28 +0000
X-MC-Unique: kSIhUuvePomsZO7qK8tvVw-1
X-Mimecast-MFC-AGG-ID: kSIhUuvePomsZO7qK8tvVw_1796853026
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D2C3A187DB89;
	Wed,  9 Dec 2026 21:50:25 +0000 (UTC)
Received: from [100.91.18.181] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 2CB6F1803AC9;
	Wed,  9 Dec 2026 21:50:24 +0000 (UTC)
Message-ID: <4527d8b6-6430-4152-b79f-cff27694fa52@redhat.com>
Date: Wed, 9 Dec 2026 16:50:23 -0500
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
Subject: Re: [PATCH v8 03/14] cpuset: introduce partition_update()
To: Ridong Chen <ridong.chen@linux.dev>, Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Guopeng Zhang <zhangguopeng@kylinos.cn>, Ridong Chen <chenridong@xiaomi.com>
References: <20261208112928.753766-1-ridong.chen@linux.dev>
 <20261208112928.753766-4-ridong.chen@linux.dev>
Content-Language: en-US
From: Waiman Long <longman@redhat.com>
In-Reply-To: <20261208112928.753766-4-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On 12/8/26 6:29 AM, Ridong Chen wrote:
> From: Ridong Chen <chenridong@xiaomi.com>
>
> Introduce partition_update() to centralize updates to key cpuset structures
> during a partition update, including:
> 1. effective_xcpus
> 2. exclusive_cpus
>
> Key operations performed:
> 1. Adding and removing exclusive CPUs via partition_xcpus_add()/del()
> 2. Synchronizing the effective exclusive CPUs mask
> 3. Updating the exclusive CPUs mask when modification is required
> 4. Triggering scheduler domain rebuilds
>
> For a local partition, the CPUs to be added or deleted are restricted to
> those in the parent's effective_xcpus, as the parent may have shrunk.
> The function returns early if nothing is to be changed, and returns
> whether the effective_cpus of the parent is changed, so that the caller
> can skip propagating the change to the tasks and the siblings.
>
> The partition root state is unchanged by this function, so no partition
> change notification is sent.
>
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
> ---
>   kernel/cgroup/cpuset.c | 56 ++++++++++++++++++++++++++++++++++++++++++
>   1 file changed, 56 insertions(+)
>
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index c217520c0a90..37b04299a3c3 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -1840,6 +1840,62 @@ static void __maybe_unused partition_disable(struct cpuset *cs, int new_prs,
>   	notify_partition_change(cs, old_prs);
>   }
>   
> +/**
> + * partition_update - Update an existing partition configuration
> + * @cs: The cpuset to update
> + * @prs: Partition root state (must be positive)
> + * @xcpus: New exclusive CPUs mask for the partition (NULL to keep current)
> + * @excpus: New effective exclusive CPUs mask
> + * @tmp: Temporary masks
> + *
> + * Updates partition-related fields. The CPUs in tmp->addmask are taken
> + * from the effective_cpus of the parent, or of top_cpuset for a remote
> + * partition, and the CPUs in tmp->delmask are given back to it. If that
> + * parent is top_cpuset, subpartitions_cpus is updated accordingly.

 From the function description, it is not clear that tmp masks carry 
information set by the callers. So saying @tmp is temporary masks isn't 
quite accurate. Could you clarify that in your next version?

Thanks,
Longman

