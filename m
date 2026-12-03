Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326365;
	b=MDnUU14DT5TcjG/OnWZug+8k0T/q/QMsXjRR3CkbraDpqrLjqPqon9lN/FBZ05EUC4g9
	 jST8Nd9DOgoC7UWY/2iYqrZEpsXvV7B6pkaFGV0bQOIRC0Ryiww53pWsugan3w5mwxSPI
	 hiD8g2qK4MqJE8S99Lx2bR9IG1wyt/+7pZVqZ+3ZTf4L3TgKmTsDHbL9MxMopT4PVFMdu
	 AlzLGr/MaTHXWHsPXCQ45iL1DSk7xX9s43LgXxCfO2rVghD8aCVSlgrY9ssoZvy2PjQ5L
	 Zd7dZ/DhaJ6Tx3HUWBYGyfX0YzNgL4ZzDJVKHIVX2c3hHhCEwwlGz4GtDJrJVh0HA1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326365;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UKibHn/aILs6PNMHFa3GeqVFQIXX/nTSV2kocaosjW8=;
	b=oLxKwbvfsVOdwSxP/5IWMV0f5ibGRQCRjl7Uh+pykgsAxD08myZkjYIEiDVSWGy0Ay2c
	 idMpU9lNBsxm8hMr1qp6QmBfZMvvxwEDGOh/GJmtSE1kDtePRSYxV/8AH8wI+DobKmYYr
	 HuuXpLXRxE+0NCEiLTO1QJnixDuBx7H5RPmJzme1Pv72L3mu32HUU+2k5ag2zu6/euwii
	 Ds8Im9VRzq/8B4LU8TzTifrvAtRcbfKlho/OSDTRF0BmPyGw2waqtVHrp98nATVBYv8Il
	 DQfrfdMoAsPSB30j0WSBNPpytAE28/+VALqJoPdeX7IOosTzFwX0bo1/QgHPRlrFqnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+x0X0O7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CEDA606A322;
	Thu,  3 Dec 2026 19:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+x0X0O7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336951F000C2;
	Thu,  3 Dec 2026 19:32:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796326365;
	bh=UKibHn/aILs6PNMHFa3GeqVFQIXX/nTSV2kocaosjW8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=T+x0X0O7w7a+A9PgLhx7PPXiNGAnhHCzF0Jc1VvDUs5qz50APTONKLVvFcAI5C1jX
	 3gQwyoY+I+/UWFg4+tBVGA3+em4KyaCZ+HbxYkPPsNlbmJJxYPWt8XZMIgCT8VfPqB
	 EAvsPsrGVNmWruIVC2hUL638/se7bRc6MCAN2Ud6u8/Wcuzod72GVQvJqOYMozETOI
	 U/Up+M6T8JrmLpmIR0o/1y7TRakAkiAHtJswoly+V2R71LFqrytBZ2TQqh+xrguvxU
	 cRCzkkgTh9Dk+UlKxKqp3EKIpnU9/PMxKeLoHhKJWxgGjXtcl2ZVS1v/q27K83/mGK
	 lqZE+Sv3AiagQ==
Date: Thu, 03 Dec 2026 09:32:44 -1000
Message-ID: <9ea4836bf167750a4b4d952aa19a7146@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Shuah Khan <shuah@kernel.org>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v4] cgroup: Preserve sign for fractional input
In-Reply-To: <20261202071733.4873-1-zhiqizhangg@gmail.com>
References: <20261126065958.89207-1-zhiqizhangg@gmail.com> <20261202071733.4873-1-zhiqizhangg@gmail.com>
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

Applied to cgroup/for-7.4-fixes with a stable Cc (v5.3+) added.

Thanks.

--
tejun
