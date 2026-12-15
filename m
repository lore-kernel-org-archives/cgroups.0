Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358785;
	b=a3kEV/sbEeXX5FdUDNkbljphxudEkLqwlloZGC+2A3qg1zB3Xk1VQGS5UWR4puzZSkxe
	 xgktLqi7E7ZzNnHHf4dXId7xvsOgAbW2aEjBIq3ZaBs/crF/STHKWY85UYxv8BOC9dzzf
	 0qitTLA61/eJYDQFsQTdhjhn/lq1LR9k+RbSF57Goa2D0fD8PNLueavK4NgddL8NXSzYq
	 guW6ATdYEijXZwmPRHwnrbgMQiujvVzHVTaVxzQdAmN3sH6Fs3iv7xyAVsSQSFI+z/nCz
	 2/wlYEYZ4es1bZlLLZOBN+Dt877aTVcuhMqabm0tVVaZKHF6qemSLtrjmlU3UXHMccw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358785;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NqiUPYJSib3UPLDLR0MQX084q8majRUPCD2aUgyZaRo=;
	b=RcK7MwN03Ocn42KXGi7BdgxovRMfIHyREHvqtD4GSl3YaSkBtnAGdEweXBVo0M46axUp
	 u6ZyNPtp+JQP8DKN4WjHw6ZThYG5e1t3RngjKdTdMUiJLp68YKJ/15JH4f2K+Y5M32wim
	 2Oh53g+ifwKTyk/HID6+Pi1Ldzf6c/U3BxaXalRHgx5s4JiWNxFCUtodmTeFZe82CXA38
	 eaoMhtEOZbmr5ppQCwUCiLa4cxB01Si+iUyXXQUaThaeds271NmPuXEnrSDcR5YE0Kptj
	 318SZPQQi9K4fQ6qnGaLtzf7Ta33JSo0Io8DQyYmnza+wAqRjWbdnsdqO1qAkmPFuVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViMsKRc4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287E1606A31D;
	Tue, 15 Dec 2026 18:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViMsKRc4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 212A41F00936;
	Tue, 15 Dec 2026 18:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358784;
	bh=NqiUPYJSib3UPLDLR0MQX084q8majRUPCD2aUgyZaRo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ViMsKRc4kMvIXzRXeKzmGcx2nF/jmqFJE3HwVyDFuU0erBHMmXCc6wQJ7lcipKfPA
	 wkTsSedsX6nxz0VCHgZ1Mfj0ry+/KpJyjq4S1LctfTNqFF92zDv+BBoywh8IsWMPFb
	 /JSkzbrUR0GRE0srsizzTxNrM/l7XGcfjbV5bI3bnuwysxTOnHPgBlumDufLb1Aq9R
	 AAGbuT7i/gBX6ObLsG6nvBKY3OujlEO4C/6B86t2jdQes7dZt+6y2KPMk91sS1NAdl
	 VQxlz+h6vovDa7vVn1nsgzg9cKGRgxx9YcXGHvsc8ShZNAMKJl1yE9atz9FjJgQY7V
	 TvOpVvBJ5LXmQ==
Date: Tue, 15 Dec 2026 08:19:43 -1000
Message-ID: <68e3aa79415ea1a5723e84915d089728@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCHSET cgroup/for-7.5] cgroup: Don't miss migrated tasks in task walks
In-Reply-To: <20261209221939.1602535-1-tj@kernel.org>
References: <20261209221939.1602535-1-tj@kernel.org>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

> This patchset contains the following 2 patches.
>
>  0001 cgroup: Convert css_set_table to rhashtable
>  0002 cgroup: Move tasks only to new css_sets

Applied 1-2 and the two follow-up patches, 3/2 as v2 and 4/2, to
cgroup/for-7.5.

Thanks.

--
tejun
