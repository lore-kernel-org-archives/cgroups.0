Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972791;
	b=Hhsznl0bq+/xuaj56P/ADyGQdLtyjGAWQCDV4MMtDnaemq3UUsUjMnI3io1WLXW1PDxo
	 l1p3Fq/lzpsiRuhhYBfGfa1xkfULxpdTF8XnLbbjap2F4/KJWkkGDuuAj+Jzl3swDXIYG
	 /GIjqIBhWOSHGlAEk4OhoFE+3aLEudout7S2igyrWBD3eBA6RCuvbTMhiJPB2Z6P+njyk
	 qO5d0sSoLXSNttg05sMgCfiUyTRWn3VSWQF/Vg4k0DN/KIpM3OsIvmtxVYT5Tg4ca/hcK
	 pTWiLCZuSyb6nI0xnHZ3zTF4kpH2YOjaFGdDOojazOVF1ATDQyvPZ4wZDOohucZ/8mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972791;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ihu1Jw2oKv32Nup7zqjOpGzOT7LXFZdZry3clXgn57g=;
	b=bjKFnbcFRMODafnkbwFcBCz5ml8G3L6LRf98GsiR0284awJYh8P46RwWhSAHyzPpxip8
	 nX4GZ0cHtr9Gml45VpqW/H+5o4edXBx7DMoBu3P+0ZwWyuolldPGryRz6ZNduZOc/O7dk
	 q1tyxgI9mjrEffOhT+q8aXucJdLVSxKzHoPPi6/a/g0lC825Q53m9+d8RYqXGmAwbwCMT
	 LX8QLEJp9wbb3/NdACyDbd69xSl9DzQbTHFBJswNIgPBTpEWzckENO+xLJ4rCyuk7z4MD
	 knaLbK1FbXxhfMWldBxeyNkaTaw4CwBo96K/aVX++qHUfAWqejQWJi4pHVyxjIU7aAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B16hNDKA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C72606A31A;
	Tue, 22 Dec 2026 20:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B16hNDKA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 698EF1F000D9;
	Tue, 22 Dec 2026 20:53:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972790;
	bh=Ihu1Jw2oKv32Nup7zqjOpGzOT7LXFZdZry3clXgn57g=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=B16hNDKAeYAK15drQJgzliP7MuqkS1dijhbyipoO4/0gAJrPXYp40rr7dFFoArKL3
	 ksau8/80ZZkvrOAnjoNYtecnRBUrFRyYg1h73B0PQ8rVGG0MMzHrLEr7ai4wiwYK43
	 7QMU9aGcnv6frlE4wuxJSzNZqwtI/z91BL19Lo/dzv8af0Kqb2PTRnhA7u6VfLLzik
	 jgRfVLSHInlx0qOV4yhdox4v4B7bqSWYNY5NLJrhukcfh0WOjpNj7qQky6i094PpYo
	 oLfIN7i1SiBr/vsFH8xwCbNWq+B/AiiZYh/xaUUuTRum2EOoxoSMufUo+OC2NC8Oh9
	 Jdeozl8voU7bQ==
Date: Tue, 22 Dec 2026 10:53:09 -1000
Message-ID: <fb5cce0d8e3aa81c848cf6646acb6322@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>, Christian Brauner <brauner@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, Ridong Chen <ridong.chen@linux.dev>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Andrew Morton <akpm@linux-foundation.org>
Subject: Re: [PATCHSET v2 cgroup/for-7.5] cgroup: Give processes their own cgroup membership
In-Reply-To: <20261215205342.1042564-1-tj@kernel.org>
References: <20261215205342.1042564-1-tj@kernel.org>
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

v3 will have the following changes:

- Rebase onto cgroup/for-7.6, which has ff056011e9f7 ("mm: memcontrol:
  don't lose track of exiting OOM victims"), and pass
  CSS_PROC_ITER_WITH_DEAD in mem_cgroup_scan_tasks() so that the scan keeps
  seeing exiting OOM victims (#11).
- Load the pid under RCU in signal_get_leader() (#1).
- Check that the flags argument is a scalar before marking it precise in
  the verifier (#12, Kumar).
- Move cgroup_signal_free() into cgroup.c so that put_css_set_locked() and
  css_set_skip_iters() don't have to be in include/linux/cgroup.h (#8,
  Ridong). The two iterators in cgroup_file_ctx stay separate as the union
  wouldn't save anything material.
- Collect the review tags.

Thanks.

--
tejun
