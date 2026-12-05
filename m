Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796457263;
	b=YvcTcdxdyApXMHrTlalA2S0PeEJ0hRr40e/DeWB/Os5XX5mywgqU+ncDRQtNJBedV1QN
	 NsLuxdqtBaOzNiY/o3hi/C4/E73XWgona/aw1cr/a4Ii/i0Yti11hbUqveDxblnwGAoNg
	 7R/lIc2ZoxhNsIUEIeOLaMtYWgipJq0yWZSZtvmhKnJtFXWu6shb5P2WzGnj0eYQDDkbV
	 nVbEm3Jlz2/o1O6pO8Cuud5EV+a1ME6lXntbfdAPOzbQu9b/phE+hyMk78nd7JfgrCkJQ
	 xvX5SAfow2/QRWp+NF6xlZaormawVenxK7nka4Nw8xQnFMJSBUs/gp9sFUUB29FzhuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796457263;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lZJ5+FQYdQb5KzpfEgzf8Aeadm+adej2oO47q5lvHUk=;
	b=3QaWHrJZqXHqO4a0QplNXmHWFyLjYiWc5UsfD/O/0YiOZJvesSMSeXY5b6JqGipTiH46
	 tMOqXYZIlyLox1sMaqV/oWAvSH2gxyTwzRdd99UCPErlml5GMv3gea3AIO343Terhp4Qj
	 ENjL8cu3QsB+CjaKYwHyRJfb7RN4Hzusu836ZTUY2o3atEojaCKaxfQihcAH2Mlj0H3Rp
	 4lOFKJeWG7q4WPVHm/UxHLKgsmqaoCXr/v0noIq5/R//zJFy41/Usrhc0YtTCiJiuKOjj
	 7ZKcL+CCETTh/RF9ZDaX6mN81qV7r6svRDheyI6Jmsu/8u5lEs6I+BNf9IifT37L8bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDSboeho;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97998606A322;
	Sat,  5 Dec 2026 07:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDSboeho
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11B4F1F00936;
	Sat,  5 Dec 2026 07:54:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796457263;
	bh=lZJ5+FQYdQb5KzpfEgzf8Aeadm+adej2oO47q5lvHUk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DDSboehotf/+aOYLgMdGMJkkfLtxKSQGpwBmX9ANOG1nriZGScrwjX3XK/ZR79nTN
	 stII/nR4Ddax+x0AakzAdIgc6EatlOCGnfKebliEHnaTrIbyoWg0YkmBaVa1lYXmxV
	 0972xWmg5SahzgR1KjWRqicoAN1srxFwcF3aVjFE6W2m3go+mgaDzNOA7DK87b4Eea
	 18blNt+1qCqPxzRhd3g8kGbGMRZFqTP/nppo2B0NTbya/+0t+AYl2PilqkcswFThfw
	 H8yjbY0PfdBLOKpSsy3UGffXWVMU65ipIDMYByFmG0Abcm7IKfmIfyDscQv9XWgIl3
	 v9LaST0Z0qd1w==
Date: Fri, 04 Dec 2026 21:54:22 -1000
Message-ID: <24a139e22ca6623ddcd12fac355a1559@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, Qingye Zhao <zhaoqingye@honor.com>, stable@vger.kernel.org
Subject: Re: [PATCH v3 01/12] cgroup: don't lose a task in css_task_iter when a migration fails
In-Reply-To: <20261204184041.1489976-2-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-2-shakeel.butt@linux.dev>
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

Applied 1 to cgroup/for-7.4-fixes.

Thanks.

--
tejun
