Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663506;
	b=byhJmGueLIJo9ohzi5ZR0nJfKPA9SDa4Vr9F5k1e7tSkxYEuaOBokEvthUX8fIeTUjLs
	 ktjFn6DS79GNKu36JDbQKWX2oKLzMHqhvcRP26G2VICPB5oheI/cOJvztkvCIDcBzQiFC
	 owHkWGibEvdAvbWQ4Oh8yu+DUCf7IcAZr14runxtd7zdQbC3Fm5LKsVwMA6Ze9kmALmky
	 panUnk00UWXxH3tEUJ7uzbb2QCtUKnu85HHufQKQz4CRowF6v/X5rOGHTSEJcS/7sWtGr
	 WsvJIJkTUaRclQvR9pDOgNSjdyg6U/HvITJl3uwTaPsDBFGGJxlAr0srrOehofb61xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663506;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aUepgzDdQdJrGqwLBTfn6CbyBwTRAFTNT2oU9RMzvfo=;
	b=a8y9YG9tFnRgV9UvWCBgnyXrODM19V3BO4y4R7vg92ompFJLipLX5hG8dD03OwguoXot
	 eXATrIjZeKJCrGp2nqhTvjZHUCq/o4UsvsqeliM/DDSzfEHRaZfIV6QURusvegYUKCW0n
	 xyu35evBos1cyTpbJLOtwMufw9VgnAT+fp1BvNUybq8gzSiYZxWwkJcO2MMKExMyI4lio
	 szb5GnZKhPrpNQ58xEgjKZOJI721At8awbliEY+Y5IhRMu7XlWaHzIZwV7Sn95UHzjGCL
	 etUIlBVjfiTI8OigDUvef/Bc3jxBZaZ0Exhf4ZRiSJcUn2NwLwGnJOElTz0VmbahSXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOmjukMS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B6E606A685;
	Wed, 30 Dec 2026 20:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOmjukMS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 888331F000DD;
	Wed, 30 Dec 2026 20:45:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663505;
	bh=aUepgzDdQdJrGqwLBTfn6CbyBwTRAFTNT2oU9RMzvfo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mOmjukMSl9wLbkxi6s7vo6Nk4ZTgud4w4uU2NjxHC3pwBIOSMCJzUnB8UIUf1F/es
	 +Xt/KT7iINuwlOXlwLR1TaWlKK98t7eubzINeixIMe7CcqDE0vQ2/LMTgMq/1Lh32k
	 eAQ8RSZxnzlQJznQL4fGpu6RnSh8PhIr1RZ/345+7aEx7X2OKgFgBhvRmBs78ejcL7
	 qVq4GVmckWeJEluAG5tIckWvPy0R3jxx236tpdFECKm42AVsV+fW4EfuLicW/wFUq+
	 ZAa1JRrmHTh+ZPWrcCHmKf9+gQIgcxreGdG2geewvywsHVZf9uslsA2uaw9pJjj3Dj
	 zEHIu/GZU4Rmw==
From: Sasha Levin <sashal@kernel.org>
To: Hakana Shiomi <hakana@lunation.studio>,
	stable@vger.kernel.org,
	gregkh@linuxfoundation.org
Cc: Sasha Levin <sashal@kernel.org>,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	ridong.chen@linux.dev,
	lulie@linux.alibaba.com,
	harshit.m.mogalapalli@oracle.com,
	cgroups@vger.kernel.org
Subject: Re: Please apply 94a4acfec146 ("cgroup/psi: Set of->priv to NULL upon file release") to 6.12.y, 6.6.y and 6.1.y
Date: Wed, 30 Dec 2026 15:44:34 -0500
Message-ID: <2026-12-30-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <010601a2b378dc61-abaf0e28-7afc-4f3b-a50b-d006967435f6-000000@ap-northeast-1.amazonses.com>
References: <010601a2b378dc61-abaf0e28-7afc-4f3b-a50b-d006967435f6-000000@ap-northeast-1.amazonses.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Dec 26, 2026 at 05:49:32PM +0000, Hakana Shiomi wrote:
> Please apply this commit to 6.12.y, 6.6.y and 6.1.y:
>
>   94a4acfec14615e971eb2c9e1fa6c992c85ff6c6
>   cgroup/psi: Set of->priv to NULL upon file release
[...]
> 6.6.y also lacks fadeedd7cfc5 ("sched/psi: Create the psimon kthread
> outside of cgroup_mutex"), the follow-up fix for a5b98009f16d that
> 6.12.y and 6.1.y have.

Queued for 6.12, 6.6 and 6.1, with the psimon fix for 6.6 as well, thanks.

-- 
Thanks,
Sasha
