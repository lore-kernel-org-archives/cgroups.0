Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745584;
	b=BDqKRE6jzjIhFuesV4HeMUfQ13kN+Vt997K2yJMTCfqmBVSj7R4yBjyzChoZnEjXqaz+
	 Focm+rb/hcI9qjDb1N+J7D3LV8SxhzbfJ3cQXpyQgWd1ZkG85h+pq6hTlxjkXtrmlJuv5
	 s9MKK5b/4IRGUz9DrO1/dMh4VoJYoar/ccA0wMLRlodR4xVh2pbtp0noALKfavsAMHgge
	 bwEWDpNk/BieCRAKlE3lA8etwvPa/qse0LCmFpEIERPKwCYpLH/Jbvl11JYE3dbTfE2wG
	 gjqp5kMt7Dg+kPfDXyuTHOwJvm0KdNPNUl3IpOJDAlWOj/67O5Uzj67RStHw83z1hJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745584;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PbBc8MHZ29xacNhZ4WlLaBjYj6Xf+LlPVIbGoPM2sbk=;
	b=mTzz8FfvVQsanVTcjtVsrOY1qYC1EHyyWBKWWIsHtcllPS139CyeMycVkifdecofaSHR
	 embEFjaaoMeX3AGw3XzfKRtwe2cNDtDlCFwBYHwZ2jeopJ4G8BPyOiQQFe/nG7J2BHc1p
	 TDHsf418qCoYT1jYsvLHs+mAP0Uo45bI6AlUbZ92+o18BpoYDmu/k1GSfcW2088QXWjza
	 DpP0dQ+ajiBheJh4hoU/oqqD/VTQJb/MunGJwx38xxFDLD/7RruQEa5Baf8gpfW96kWMp
	 X1xXZooArf9crgCL0DT0awP3jAGuOM3ZbHiqcFWGJB3udEKChA3ZCR0pNLw8KF4KFYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VksQGdBm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8637C606A334;
	Tue,  8 Dec 2026 15:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VksQGdBm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ED031F0092B;
	Tue,  8 Dec 2026 15:59:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745584;
	bh=PbBc8MHZ29xacNhZ4WlLaBjYj6Xf+LlPVIbGoPM2sbk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VksQGdBmramOu6zMD72yitUOKhBsvORkLRmeqKmHwVX2lVCW+LJidkQmf4LQE/7p5
	 WbXpIxdtyJOsYCIv7Edry05NN1rqPF5yyFhPF0QA8rBDCH/3AAUDDCrvv1stcMZhv1
	 HcSbuhiAMvrYhwN1JNi3zDZhJHn0dwaV/lN5IPUHudVXWWvE8S14G64cJU0lFig2tv
	 X/BNS8Boi8MTdLE4oGSuRei/byuyvoGdmgXvs1AQ5VmV99I70A7XcRqKDmYR50Hvxr
	 eVlbVxMl5jMEJI95hwUSYDd25VfJsU0ImevUDWkuI1H4qyZUKXpgagl4ljAALkYBoX
	 eLzwaAAQtvacg==
Date: Tue, 08 Dec 2026 05:59:43 -1000
Message-ID: <f9bf86a3423adcc0fba70ccf6a645b50@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 04/12] cgroup/freezer: check own tasks and descendants for the frozen state
In-Reply-To: <20261204184041.1489976-5-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-5-shakeel.butt@linux.dev>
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

Applied 4 to cgroup/for-7.4-fixes.

Thanks.

--
tejun
