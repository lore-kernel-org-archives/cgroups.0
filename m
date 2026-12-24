Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080708;
	b=Rs0aYjQovfEmrNvbJDHONBnmpMCyYShxASuAqToiHISdZvxHaaOGUvdAp8Pcym7Q/RuD
	 28KLgvSiN7fgrVcUqpOTryz0061/+S5JIB2qGYU63j2EaVqwnGo5dyy8QXVkjrQVMxJN/
	 ShS5NAnTJ740oNGMuf5++stXrfjiAC3XsnII5/sBeOf9m20ngrvipuH6S0FZdHK6yakRt
	 +m16X0BrxCZ+kQxVv41XWOmV4VoaFWuOeTnOap8ogTvhoz3WWx8ZVLVzo+K5J+68xC7MU
	 TyrPDI+qU7vim9o6dZFvyLUPyufqACnAFYn2Zauq4fkWusRYeYrI0dyROpuFJ/QSw3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080708;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:Cc:
	 X-Lms-Return-Path:Message-Id:Mime-Version:In-Reply-To:References:
	 X-Original-From:To:Date:Content-Type:User-Agent:From:Subject;
	bh=eG7hUR642sywN3EMgeyWVvg/lWh2tV77NwrobyY3EZA=;
	b=Fk7OvbsecuWUAJ9S52qPnN13SZV49tf5/RS7YmmMP22uwHrb5IAUkAu4szFCjeCeMpWp
	 tibETAxi4BsgfcJoJzNl/BQIKBeKItONlaBjeapAadPw3GCeI9VGb48Q1IKtVxdABMPXZ
	 mFZ8UZ95B5m8Z8Wej95CgzgT2eLaTJj+tIYemlVY+J68cPdnB8/14YROL5uYajvXji4wJ
	 XkxVnGFoGZxG+gLcmgtaN8N0I5V3aS/HhYfKMQG9ZCzN3DjpiWdFSFK6iu+YMHg0Nl953
	 o5oz/eOxbM7j7aS7rYbGKwYx7uaDMZsXLTnvWBUA3bSovFTnF8nyrFzcHsSGxnhLfKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=AOiESyCR;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E0B606A31F
	for <cgroups@vger.kernel.org>; Thu, 24 Dec 2026 02:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1E0B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=AOiESyCR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798080697; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=eG7hUR642sywN3EMgeyWVvg/lWh2tV77NwrobyY3EZA=;
 b=AOiESyCR0kV8DK9exAkEnWEdCHhHnwpg8kCdOBAXL8uwUTjfPx3ioS1HKJcruUovbDL4pI
 KzjPEJgIsFTsFsw0bYZvDfs96zf9oQ6pW8z995gEmuuxmrYmRAfOZl4k1Iu1Zy676Pu84m
 9DkfFtDcISMrbFX0K62dIX6tPAkVISQQiisWaZVWv603Vusq+rQYWBtzGLV9T0l1eM2hYN
 ewBwqKyIcvjhZfUrDJLSriwBL3opXck0vSwWCZTC1TsMEG6iXsghhWaA0zXfO/8C3R/vuN
 1IpLjMjJoBYNQT3knzuNzDGFN5SUC+aqOV6oa36RuyhUeP1dwF0Cz2MrS7QxyQ==
Content-Transfer-Encoding: 7bit
Cc: <hannes@cmpxchg.org>, <mkoutny@suse.com>, <shakeel.butt@linux.dev>, 
	<jp.kobryn@linux.dev>, <yosry@kernel.org>, <ast@kernel.org>, 
	<cgroups@vger.kernel.org>, <bpf@vger.kernel.org>
X-Lms-Return-Path: <lba+26b2c88b7+ab55f2+vger.kernel.org+zhouchuyi@bytedance.com>
Message-Id: <e22b2ebc-1a89-44d1-b8fc-812e0116540c@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <1ee10ffcb2f2942f22b0e1850b1a7338@kernel.org>
References: <20261223165031.435143-1-zhouchuyi@bytedance.com> <20261223165031.435143-4-zhouchuyi@bytedance.com> <1ee10ffcb2f2942f22b0e1850b1a7338@kernel.org>
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
To: "Tejun Heo" <tj@kernel.org>
Date: Thu, 24 Dec 2026 10:51:17 +0800
Content-Type: text/plain; charset=UTF-8
User-Agent: Mozilla Thunderbird
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Subject: Re: [PATCH v3 3/5] cgroup/rstat: Make the flush list per-CPU

Hi Tejun,

On 2026-12-24 7:35 a.m., Tejun Heo wrote:
> Hello, Chuyi.
> 
> On Thu, Dec 24, 2026 at 12:50:29AM +0800, Chuyi Zhou wrote:
> ...
>> +	union {
>> +		struct cgroup_subsys_state **updated_pprev;	/* back link for O(1) unlink */
>> +		struct cgroup_subsys_state *flush_next;
>> +	};
> 
> Can you make ->flush_next a separate field instead? Sharing the storage with
> ->updated_pprev is too error-prone.
> 


OK. My earlier measurements showed that the memory overhead of
the extra pointer was small. Keeping the two fields separate should
make the code easier to maintain.

I'll drop the union in v4.

Thanks.

> Thanks.
> 
> --
> tejun
