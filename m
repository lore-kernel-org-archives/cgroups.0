Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874379;
	b=nP3Pb/whnrHmgUodo8xonXEaL2ptnAkY6svtsYrWSL8VFeJzFAAe31XfdHS1eA7dhMwb
	 /8MLgw3t+c6Tkptl2tUj7Zfzr0MNMzAbMS408Ij79LcM6+mKe3T8teZJhqMLQwBfu9rg9
	 QR5toolzPaoVRbxx9G/9LYZ71CFjzG0Vrmso4ZRHxZwA8QxjbtKgPW1nk5mkk9U9tEZFu
	 ZVQLNW+3yfHZGRcJ58fupSMDMf9SIGrX664R715xMFtn1zqUwYKfNjvxP4xXijTs3XDfe
	 KzFdaWvn1pgkeHo8X/sz5aM3di9gbLFNqUhGeCXvqSC3NF4PkV7+ff5BiVt04q2Zctw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874379;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8HdVX5hoxYhLouSfan3CzW0PjuF3gt1iMsR3wMAvzcc=;
	b=ULCQJ4i0tMdLoIfHxlejbR+51LK95uiJPhypnUzZ8Lb0lN3bkhH3q9eXDHGP0nYXdKoO
	 /tfVwmjtql2rHehM8RRUKXFXssOJh+YZMyZFeu3C6T4JrzXTWF1P165YG+Q/0H5eX4aF2
	 7wgYQ/PCFFFO+UVPoN3Jji9ILdDh81cEjZjgxuE/7/aqQfiAZSCL1SQJf5rFsakeI3PZn
	 9frSRKNu6yAY4O3z4E9JkbumRjquMtRDPWZ6awHRpHO8dEig/dFu4TtopRaAH8W5cnQYV
	 NyvDKcqyGbam/a1U25YmrK580/q+V/b0xn+fH7vZeF7HIimkJW0kHnKVqGjNcYtRkGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HXvfnhVQ;
	arc=none smtp.remote-ip=95.215.58.214
Received: from mta1.migadu.com (out-214.mta1.migadu.com [95.215.58.214])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 476E2606A31A
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 03:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 476E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HXvfnhVQ
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3qvea7aGjnW6NCyxrvfI7mdCaHLGsJea1uJ7vmSBjZk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796874376; v=1; x=1797479176;
 b=HXvfnhVQVifHd3F4cGUcuYFsMxKbZDuZ14PSPR1cjkLjT3ThMJvfe5p2P969ImLkKAjRUunC
 IbdhjZ/P6MDmkaMis3xA7enTlM8RLMub7EGmQqDFR4UiRKaOUtxn4ywnkeXKw58tZtP/R+Lg4Sc
 N3XdQsjQsPQVIwg+Vwd6GUy0=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id aff4738ab0398107;
	Thu, 10 Dec 2026 03:46:16 +0000
X-Mizu-Trace-ID: aff4738ab0398107
X-Migadu-Flow: FLOW_OUT
Message-ID: <9ec76cb0-87a0-4f7d-a59a-e4edef4e2948@linux.dev>
Date: Thu, 10 Dec 2026 11:46:10 +0800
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
To: Waiman Long <longman@redhat.com>, Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Guopeng Zhang <zhangguopeng@kylinos.cn>, Ridong Chen <chenridong@xiaomi.com>
References: <20261208112928.753766-1-ridong.chen@linux.dev>
 <20261208112928.753766-4-ridong.chen@linux.dev>
 <4527d8b6-6430-4152-b79f-cff27694fa52@redhat.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <4527d8b6-6430-4152-b79f-cff27694fa52@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/10/2026 5:50 AM, Waiman Long wrote:
> On 12/8/26 6:29 AM, Ridong Chen wrote:
>> From: Ridong Chen <chenridong@xiaomi.com>
>>
>> Introduce partition_update() to centralize updates to key cpuset structures
>> during a partition update, including:
>> 1. effective_xcpus
>> 2. exclusive_cpus
>>
>> Key operations performed:
>> 1. Adding and removing exclusive CPUs via partition_xcpus_add()/del()
>> 2. Synchronizing the effective exclusive CPUs mask
>> 3. Updating the exclusive CPUs mask when modification is required
>> 4. Triggering scheduler domain rebuilds
>>
>> For a local partition, the CPUs to be added or deleted are restricted to
>> those in the parent's effective_xcpus, as the parent may have shrunk.
>> The function returns early if nothing is to be changed, and returns
>> whether the effective_cpus of the parent is changed, so that the caller
>> can skip propagating the change to the tasks and the siblings.
>>
>> The partition root state is unchanged by this function, so no partition
>> change notification is sent.
>>
>> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
>> Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
>> ---
>>   kernel/cgroup/cpuset.c | 56 ++++++++++++++++++++++++++++++++++++++++++
>>   1 file changed, 56 insertions(+)
>>
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index c217520c0a90..37b04299a3c3 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
>> @@ -1840,6 +1840,62 @@ static void __maybe_unused partition_disable(struct 
>> cpuset *cs, int new_prs,
>>       notify_partition_change(cs, old_prs);
>>   }
>> +/**
>> + * partition_update - Update an existing partition configuration
>> + * @cs: The cpuset to update
>> + * @prs: Partition root state (must be positive)
>> + * @xcpus: New exclusive CPUs mask for the partition (NULL to keep current)
>> + * @excpus: New effective exclusive CPUs mask
>> + * @tmp: Temporary masks
>> + *
>> + * Updates partition-related fields. The CPUs in tmp->addmask are taken
>> + * from the effective_cpus of the parent, or of top_cpuset for a remote
>> + * partition, and the CPUs in tmp->delmask are given back to it. If that
>> + * parent is top_cpuset, subpartitions_cpus is updated accordingly.
> 
>  From the function description, it is not clear that tmp masks carry information 
> set by the callers. So saying @tmp is temporary masks isn't quite accurate. 
> Could you clarify that in your next version?
> 
Thanks, you are right. tmp->addmask and tmp->delmask are set by the
callers. Will update the comment in the next version as:

* @tmp: tmp->addmask and tmp->delmask hold the CPUs to be added and
*       deleted, set by the caller

-- 
Best regards
Ridong

