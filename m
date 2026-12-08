Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745000;
	b=et7c95Lyn4AwYLvJf1Lq+m+JgrrE//bMCbXtw1nYid0Aj+Bhbfzm+W9hwbrfIOr5Q/le
	 tlHp4D8HGHV7OVf8I4SKw5SDUuQWwHJgcSAm5tZQ0EGnBjj8wjz9fpdthaPQ5XA9EFuZn
	 2rTvb65EUN8F9JPG9dpU1feJ+3A04/TgrkWJsBzUEoUl3or4zhOFGd+GBr4VSTC+9qgeE
	 ivsKpskZg8zxDTgIweHbyjLsdy4U0Qb2nmwuNFMDavyhPEtsg82WhnPOPsvrT4CWsExAt
	 yVGpGbyr1QsBMRBg0k+8aQB/Vx4KSVw5Wc7CfYvCtCJQE3uDbnEYVlqvP5jMxoUEZEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745000;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8E2/4HztQdtISEv5iP1zb+Y8AhsIS+HjZz2WTAIG3CU=;
	b=GI9nLKtW5ZoCWUa0VntGIqetlLMqyjzH2nbtuuefWILpRYUbFM4TuttLN26C5EYL8s09
	 B1yqUBB7RusgYFD+PlkhqqXI/yH565cX2nVStN6Xvan/Mb2vpLU60UzR4E5OGHS9mWrj4
	 3knHCv6IACVFaTOpVbBNMi0c/0VKyOq7PEMrkbVrbNmC1M6cqRWXLk8Y9n73Opm8mUhTU
	 Ge9hj+g1R99PQHgpvYHKj4NSkRWC/v+4FiQHk2VC45/BMVTihZegoZNhbFdfuv64QN6qg
	 rbGC5LVnisc7uURf9QqnDDkpWVVYnYGIY2Mn2hm1v2RXa6tn3bLiwrtgpmRwTpylG9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=es9LJoNh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF84606A31D;
	Tue,  8 Dec 2026 15:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=es9LJoNh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E14C61F00936;
	Tue,  8 Dec 2026 15:49:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745000;
	bh=8E2/4HztQdtISEv5iP1zb+Y8AhsIS+HjZz2WTAIG3CU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=es9LJoNhtwtUP7vBpqslzLt0NYHc5ulY8dE3Y13r+CrKLckHap+GavhnBTG1PdbeN
	 kyLatZbGTSR8tMv7uXC9P3515HJia+d9UYLaLF0+Mt4IofhGpPa1Jgu279SoHuWsVq
	 RjZn8YKlxFtfa12F5dE7+3anO0JoVSDrHc4fChdm2T9Sqb3U5Zh5DeRdQIGw1O3t/9
	 TNxQ2cyS7qRLRXH5HA8MMIBt6dLCKcKp5rRXvvqugicm4W5s1uV9ZjNYWvdYFWcxhp
	 CjeK8rnD02X+BQ6D0YDw3qu41VdsrYM1nCyvYd9Bhj4BI8uuUvV02I4mZqdCbogqIX
	 z2CaRzvXETocA==
Date: Tue, 08 Dec 2026 05:49:59 -1000
Message-ID: <5ce23cdb007c0c5d29bc26ab04a1f624@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH v3 03/12] cgroup: refuse cgroup.kill below a threaded cgroup
In-Reply-To: <20261204184041.1489976-4-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-4-shakeel.butt@linux.dev>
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

Hello,

On Fri, Dec 04, 2026 at 10:40:32AM -0800, Shakeel Butt wrote:
...
> -	if (cgroup_is_threaded(cgrp))
> +	if (cgroup_in_threaded_subtree(cgrp))
>  		ret = -EOPNOTSUPP;

Can this test !cgroup_is_valid_domain(cgrp) instead of adding a new
helper? Then cgroup.kill works only where cgroup.type reads "domain" or
"domain threaded".

Thanks.

--
tejun
