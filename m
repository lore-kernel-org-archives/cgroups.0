Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751541;
	b=ZJcLlR8yseV9tA/NMGHRj3McjjXZnHAivmkIMKpR3FpXB8HpDsiw5y+KGYt600Av8k54
	 bbNRSnq6Ki/5i64UgbdBbXXYNKeMqtBynZXzMtcUQzqqMqZrzwMllhdPIo0/gyenDp1Kr
	 Me8nWjRVYFG1zf6fExfudAUYuF9gBpRKNoECGoyIU15/3z0AYp0nG5TzMUDPTCNjf5CU+
	 RCS9mYNeEBBxyAGDG14h/gdA/7um46vQXKKJFUXz64Yzpoq4FlIXdQ8Dv3lIin+Yev08g
	 DfpLYMBGY0g5K3TDv28/YgFtJ0FQZPZ5WOMGyTql6Jp9BGifB9NR7jnwJy2ZIDa6S5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751541;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wwSJv3/CkLe5YKeCLhhWcIkM+L9PVV4bVhkvMPPywlU=;
	b=0yoDb6cpc8+4xOPViVT8Nb0bJexf4jDUIeJ95IgarmkI3JvzKTWdWxsqq3ctTducGljf
	 1hwtO1u8qgg1K4xrWEYJHkgNAXuy+hvRcmLrcF/qtKTd0+5bOKxjKiokvW9u+FkgxEwJ7
	 llSLOzQP9rnkkd7FbYEN+90WsgbwwzgL3Z7/sYkSpPd6aLQXEW/MsYwCxQcYH238lBy3P
	 W83ckR6xDAVNSZhGcrj13XbHEGwmWk3XHTfhZU0dSaGaqhNLLLGWnWvZD1p1qBAs/kFGY
	 9BE13I7t9ql8+t7F0mBkoSO963uHRMp9vuOenoHoOMP7zrE91WsLEVFvVnexCVGBshQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NfMglAl/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BB0606A31D;
	Tue,  8 Dec 2026 17:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfMglAl/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E79B1F00936;
	Tue,  8 Dec 2026 17:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751540;
	bh=wwSJv3/CkLe5YKeCLhhWcIkM+L9PVV4bVhkvMPPywlU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=NfMglAl/TOeVQB/BbB02LXXT8cqQIyx7ikZ/loqD/mmTZfYNpsuYVmNHMGfER5l0k
	 ax9NWBfzImEGPFRi4v4kLoShNpFgK1hFOHEh3Mz0zF5jShbuzY1Q1ES7nr/uSXJNbH
	 dRbS780RoXRn+liYYjAtI2e6Khi+MkTXqYYc2HmEuhgPm6rliADEh93Ig/JRHS80SW
	 kot7/aBucOHhbiS3+rTUrEqL/U5Q09uMHplGrV+6GkfLt9ksRjNvxYTtA6WtxRM//o
	 G2T7M67JLATXHfZkqLBKJffKf7bQvhTw9ez2FDPMQzcROtkAg4XkucoGspFakqP9Rm
	 HrwgYkCH2W5Zw==
Date: Tue, 08 Dec 2026 07:38:59 -1000
Message-ID: <3d8e9f814ae1132b015efa8dcb1a62f5@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, sashiko-bot@kernel.org
Subject: Re: [PATCH v3 08/12] selftests/cgroup: test the frozen state of a cgroup with tasks and children
In-Reply-To: <20261204184041.1489976-9-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-9-shakeel.butt@linux.dev>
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

Applied 8 to cgroup/for-7.5.

Thanks.

--
tejun
