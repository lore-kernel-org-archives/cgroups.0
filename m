Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364217;
	b=ooJv+JXJKRlAnUQhOfhnaFerChxYD+/XngT5GTYYNbqu5lbTmAp5K8uqmapNUGi5WTd0
	 n6QLpAjYkjwPJnuhm8v4jdry+QDhRE731rJdUDX3yLbsvLacc3E0TPF9seqNq/WKsw592
	 vNjzndEGvhl4yb6ZgqBxn7qTGvoImSOCXQslu5WgQBm6r1eHeq8Y+dx6idfsKSSGvENua
	 91JTd4RBOV8zwMTKpcIEldWGBWGbJi42aGww9WuAOxFEsJHq9SnLxmkdrUV/apE9IWw0J
	 o2NiKPePuQhGdBFy9lw8XiJa+0DodWwMm6XRh/kXJlvvhXcGsodOjmIMl3W/9sXJi1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364217;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=M8WSaCOVOxeNNm8SfNBOHvIPTCS7HfIP0G9NCIkJamk=;
	b=jtTKjKT1DwxZM6FSy2ck5GCZpoKp/HgFdXZXei1JE+AmP8lT+cULEuVhJUnrhdlMWDqb
	 2DqMO9KVUdkHnaD7PhspaPR9ddGyF2f4BWFt1Rmi2Lrl2KUEMfL2hT0fKYoNz1pNOiUXF
	 6aTI8MsbklZpvF6whHvX/0NIm7kuQ8lHL8CjVrRldilcU0UmQooVCzsJFxFr50k4wQnN8
	 p2mgH6b5hZiS9sq5XkoyD3cFyhuuNF4K4ivCmackWvQa7q+KjpfU0LNR/LJlQvx5gSmXe
	 7ZoLKg05oK2vocFlWXTuqD/oTwRGK+foXPYUF50pONj0TMTl/tOTUfv6yh51g2mhuhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OED3nAwD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88E5606A322;
	Tue, 15 Dec 2026 19:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OED3nAwD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF9DE1F00936;
	Tue, 15 Dec 2026 19:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797364217;
	bh=M8WSaCOVOxeNNm8SfNBOHvIPTCS7HfIP0G9NCIkJamk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=OED3nAwDojhu/GfvAuHpzg4qWcxS+rzaRl5simLeucJCS4qcuCi8ybq0zJHXzRcs6
	 h0nHC2670o/8qx8kdzg4ABr0GD9lKoVOxwXKN3Mp2QQx5y8EL12coo1e7cOb1r0tx6
	 +mr3X4PCr7Lhc0TK+6IZZdYjSbgb68Z+NQSicSKo=
Date: Tue, 15 Dec 2026 11:50:16 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Tejun Heo <tj@kernel.org>
Cc: Jin Huang <studyjinhuang@gmail.com>, Johannes Weiner
 <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Muchun
 Song <muchun.song@linux.dev>, Michal =?ISO-8859-1?Q?Koutn=FD?=
 <mkoutny@suse.com>, Shuah Khan <shuah@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, cgroups@vger.kernel.org, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
Subject: Re: [PATCH] selftests: cgroup: fix pipe fd leak in
 test_memcg_sock()
Message-Id: <20261215115016.f26b684b3e729cd4c10b2266@linux-foundation.org>
In-Reply-To: <c6ccfcb7f336f17a9567258b36df57f1@kernel.org>
References: <20261210010125.723547-1-studyjinhuang@gmail.com>
	<c6ccfcb7f336f17a9567258b36df57f1@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 09:36:33 -1000 Tejun Heo <tj@kernel.org> wrote:

> On Wed, Dec 09, 2026 at 06:01:25PM -0700, Jin Huang wrote:
> > test_memcg_sock() creates a pipe for each tcp_server child it starts,
> > through which the child reports whether it could set up its listening
> > socket. Two error paths jump to cleanup without closing that pipe:
> >
> > - if cg_run_nowait() fails, both ends of the pipe are leaked;
> > - if the report cannot be read, e.g. because the child exited or was
> >   killed before writing it, the read end is leaked.
> >
> > The leaked fds stay open until test_memcontrol exits.
> >
> > Close the remaining pipe ends on both error paths.
> >
> > Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://sashiko.dev/#/bug/linux-fe34da2e-65ed-4efa-8c39-30afefad3e4b
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
> 
> Andrew, as we recently had a conflict in this file between -mm and
> cgroup, do you want to take this one? It applies cleanly on mm-stable.

np.  I took this as an Acked-by ;)
