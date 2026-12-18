Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619448;
	b=u4gI+hdIb5BQo2s+ZaLhZ13y4ubVoGpUsuhR1gfdnGmjlwBR2VV41Lq7SmN9FmuWcyZq
	 cHOV9jjjm6EnRNwWI9AF7HZ6B8tSJE9NVD/esMOCF4e3MaexSngNDn5+nEWojfVcelxWj
	 TpKg/AkNdjPuenEZO35aCmrh5WwnS4wDpkFVElLTl+tz2PShl6kpSlwrFVYIGnPc9MvLH
	 Q45gLCybr/erkB1rWsnovq6Ilw2+tX3V8mCKVY8eYQ7Ws/VuTuV3eTt8zp7boeYHh+aSV
	 eS2XOf0/AqFkXHbW9E6QQ6Sg2m54OFUNsGEzyfh0Ym/3BSPc2aPQOgKfeJJLL2ptTzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619448;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=N10OUKEPNDQqOvWrpiirI6lnBvtoXA8fcAEsiCW6mew=;
	b=wMPZGQMcfBLx3XzKKAel3ID4BLXxU/XU5M0qt21liVKoKD5TzJsL30Z8ZbbUziVwYxh0
	 eUK7urWTkiQN3Y4GAvac/MLKIIOcTxZg7RRe9WnQGw3hyq9OtLoOvvLGPUmFHZ7K3/VrL
	 YvZjlZTw5m6Vmi8Sjj1tmduNluMFo2oN59yy7ai64rxFufKyF8/uTV40vG4Barzh7D+O/
	 2hEYXpsY/5j79q6nBXwzG1vNX7SZrx1+In0HEDa5AUpF+P+8LkV/ALPLHnwXOe9qMgZSa
	 dEOvUlLiheWKEIf5fbAjr1VslPv8wuSP/tXyT1vz6WFQjyuPtbhJ0G68g4bmlXmfStg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hjY+k7QF;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E249606A32E
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 18:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E249606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hjY+k7QF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797619446;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=N10OUKEPNDQqOvWrpiirI6lnBvtoXA8fcAEsiCW6mew=;
	b=hjY+k7QFmCafjcSJu3Jj72LYbamObo6ozcGW45MEvGFvteMVyMFGrrOxbFFfxIEnKJtz+X
	m+QiXVPo6DcFobtXapVJ0RWNgfsl6NXllYW/FfBkdvIC8FjUBUofhOu65vHsLAqG+ecJCJ
	mPZv/BqP+q0SPqkEZC0J4gDYt2hDc8k=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-144-Y-Z5FMmfOt6CoalPG_G8NA-1; Fri,
 18 Dec 2026 18:44:00 +0000
X-MC-Unique: Y-Z5FMmfOt6CoalPG_G8NA-1
X-Mimecast-MFC-AGG-ID: Y-Z5FMmfOt6CoalPG_G8NA_1797619439
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id BA01319560B4;
	Fri, 18 Dec 2026 18:43:58 +0000 (UTC)
Received: from [100.91.18.181] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 7029B420;
	Fri, 18 Dec 2026 18:43:57 +0000 (UTC)
Message-ID: <0b05e3e2-475a-46d1-84c9-75cbe4938d54@redhat.com>
Date: Fri, 18 Dec 2026 13:43:56 -0500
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
Subject: Re: [PATCH v3 1/2] cgroup/cpuset: Avoid allocating masks during
 partition teardown
From: Waiman Long <longman@redhat.com>
To: Ridong Chen <ridong.chen@linux.dev>, gregory.herrero@oracle.com,
 cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, peterz@infradead.org
References: <cover.1797322208.git.gregory.herrero@oracle.com>
 <cover.1797540207.git.gregory.herrero@oracle.com>
 <20261217204753.53696-1-gregory.herrero@oracle.com>
 <3fad734d-16f0-43df-bdff-24b09859441f@linux.dev>
 <5c0f0d04-08cc-44d9-b50a-fee279b4774d@redhat.com>
Content-Language: en-US
In-Reply-To: <5c0f0d04-08cc-44d9-b50a-fee279b4774d@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95


On 12/18/26 12:30 PM, Waiman Long wrote:
>> Longman, this patch makes me wonder whether we should go further and
>> avoid these allocations elsewhere too:
>>
>> 1. prstate_housekeeping_conflict() allocates full_hk_cpus with
>>  alloc_cpumask_var() and returns PERR_HKEEPING on failure, which may
>>  invalidate a valid partition. Sashiko reported it on my series [1].
>>  All its callers hold cpuset_mutex, and it does not call any other
>>  user of cpuset_scratch_mask, so it could use cpuset_scratch_mask
>>  instead. The mask would need a more general name, as it is
>>  described as being for task attachment and sched domain generation
>>  only.
>>
>> 2. update_cpumask(), update_exclusive_cpumask() and the hotplug path
>>  also allocate tmpmasks under cpuset_mutex. They could share the
>>  masks preallocated here, so that none of them fails on memory
>>  allocation. The hotplug path drops cpuset_mutex while walking the
>>  descendants, so it needs a closer look, but each use of the masks
>>  there is under the mutex.
>>
>> [1] 
>> https://sashiko.dev/#/patchset/20261212102341.44275-1-ridong.chen@linux.dev?part=13 
>>
>>
> I am thinking about that too. However, I don't want to burden Gregory 
> to do additional cleanup work for us. We can build on top of his patch 
> to eliminate temp masks allocation elsewhere as follow-on patches.

Another point that I want to emphasize is the fact that update_prstate() 
is called when a cgroup which is a partition root is removed. The 
update_prstate() action is just a small part of the whole operation, but 
its failing due to memory allocation error will not abort the remove 
operation and will leave the system in an incorrect cpuset state. So it 
makes sense to make sure that it will not fail due to memory shortage 
problem. The other cases other than the hotplug path are less severe and 
it will be nice to eliminate the memory allocation failure problem.

Cheers,
Longman

