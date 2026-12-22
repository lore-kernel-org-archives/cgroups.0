Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797964267;
	b=YhA6iHIlrnLFDir2lMIbAbhs11NVka8cu/yKckm8GjTAbofFouzMEZbQbQ/YqJDlsJPH
	 kdZQYS4HerwYsiGlZ5c0FDWjzeUVzBo9DO7IajRxUPPXqBIjuWAsp9AjCS7WkQ+yiRo6I
	 kEY3vmo6k+DOzd2+z2ILu38ItEUgSQOzZUfsdd+jd+Gs/z6xU//QJW5MhVKDgJjBHUcbI
	 vVCKbbBGNaAA23bal0+V9CCqtaXyitI5l4t24hje0VBcdBHXM02p3+bPWpk3mNOKJo5/y
	 6oPp/r5p7SVkn/9y1CQo15WVpDGqKhriiF+80vSysSS5y5YWHwJ20r4/pFNahuWl/3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797964267;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NBSp1NprXJEMKyP0+5a9ilqXyd7d+S+v1hiLwvIg+2E=;
	b=ZyP2fCU8EFdwOo0UrmqDyYbhPVaSB/kes6kwfwOJmlbS+0HxDKifHpixG7zr8HcwVWzJ
	 HD2aM/SSsQj7fhMpDfil8E87RyOcNNHRj8+GNH99NS4Qe4nPXMBEgInidorPK7RbDc6Ya
	 xb3fCuBd3Fh9ABc2NrhyudPgY2j4NqViZVTxHqQFC9IvoKqOu39dFpi+K4AiXJhFvUult
	 C0lkoE9D5a7LP42D74Mmo43zQlJYQw4mciRAqcFr6GKnvkYn6+5lDHfLzECEMN8l4d0aC
	 FvscUrJpto+f30rcz5nWX878xis1rrEU5Nc+ND2F/jVsTXbPpi+DPGr15dxEaEBklWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQ24vmRQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05479606A31A;
	Tue, 22 Dec 2026 18:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQ24vmRQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7514E1F000D9;
	Tue, 22 Dec 2026 18:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797964266;
	bh=NBSp1NprXJEMKyP0+5a9ilqXyd7d+S+v1hiLwvIg+2E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EQ24vmRQylteIz0AlLOJKh9QFV1vHi2zTLzfSahdEHnV0en+BIEOtLc27KhmcKsD2
	 yPWJo8WPn1ijUhCuOxg8z24Ft4+vXk1mdzCUOmhYYBpa6lqJWX1Yj2qjeR909UMwUd
	 5tvPJvdzc7h5Zh6uoBB20hjy8Ul+3w0bPuFBmAvby+sHOi/HtyoE11RM6haXTjUc8T
	 5N8VJy3EwawWiOxFlE5bnL+h5n+KPHjg1aEgQvKH+G6+MO1C7NMFqNzRgRZ8A5ChHh
	 5CMIkKKX9/IStS5FDYTryJs1Wpear+hkvd3RgbD6obo6RDt4Dl5aZg4eRGQygllqPC
	 fa7/wf+VmYazg==
Date: Tue, 22 Dec 2026 08:31:05 -1000
Message-ID: <38dcb1b600ba6a85750fd605cb7fd048@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, Chris Down <chris@chrisdown.name>, sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/8] cgroup: factor out cgroup_kn_break_active() and cgroup_kn_unbreak_active()
In-Reply-To: <20261220020240.1706607-6-shakeel.butt@linux.dev>
References: <20261220020240.1706607-1-shakeel.butt@linux.dev> <20261220020240.1706607-6-shakeel.butt@linux.dev>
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

Applied 1-3 to cgroup/for-7.5-fixes and 4-5 to cgroup/for-7.6.

Thanks.

--
tejun
