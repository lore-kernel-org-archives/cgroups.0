Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363394;
	b=ozwqhcguHkhdTUNSrSUqXqp0npZJlHmun26qHkoSpufWLCkNJP8Dr7s3kTzeVfCAcXCJ
	 b3SH8rUS5Ml/P16nbIJSdewlReeCZnGypcWZcDZJV75xsMVell7NwdYTn6GvbOr+bdGd2
	 OHjN9olwqEDbN5gwVSlD41yNIEVBvjDg5QuSaSsed5Syc4IfCuAZr3HQVNNd5O2waEwi3
	 79nYK0aq45qq1hWzRjop68zpBIsxHn0z8BHi4LLdwivljaQ0baz7nyM4b1xbXBSc3C1c7
	 DmtbY8zLpwCbb10lqZd4GisrcpY4uTZYlvrQnzCJoIlenVIk3ZdwTo913viDsxZ7pag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363394;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Su/h34yPyuvtmCztLXaRCDwtTj5AvPCt3oK+kcDrD0k=;
	b=dM+mVwmlG01YSczWJ06bxG9RmjdaLSI2L8iJwUzXrJR8fPmkgI+izclULCQXLiYiw2sp
	 Unur6NpSUcQhpoccCjIMYiLhQkSTkPJPz7BBAy2XKkMgtflryOCfd3LJogX1HSZrb2u2C
	 AkyZJUDgEbx2dcq4n3ySiZt0dgz7Jpxo3t0J3nL/9OzSLBQvm4NmCWtVpoiFc2jGeYPsI
	 iXcmE5YwELn8eDT7iQD89SAZYjjtAmpiXXhi5+t8U8/wQdTpf5VduRKkJ46XflVmgHJ5i
	 EOzHh5ZMsa7V9fNkQ80uOH1afSHQnrhEmCI9SH4vPzjJHjPKdfAH/7GyNiaoZqFLEEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d21xy2Km;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5B2606A31D;
	Tue, 15 Dec 2026 19:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d21xy2Km
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B3781F00936;
	Tue, 15 Dec 2026 19:36:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363394;
	bh=Su/h34yPyuvtmCztLXaRCDwtTj5AvPCt3oK+kcDrD0k=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=d21xy2KmZ5EH+DLM0P1MB4+6PhBTlmhgxdc/sdmno1//0ozK4HER1pIDUGQQPF80n
	 f4hXKLxTDZ4ZlBgAApgek5LXxw8nDdoa19Q10snXYFbqLpbkCuMluZ+wAmYWUjiJrC
	 w2MVpP87I82ICPMaYFmCCmA4/L4RxAgvL5XlOJEgCmzbv8/1ni67cuBkUldfTDqo8O
	 FeI3MpUzNJrDD8iMyyYkuBerZz3RN+sJ1U4hTjkA3NPf3rpFe1XDHa44XB/vKis2fZ
	 76l5Lm7vUd3NoyLkDnkG0mo0UaFpdMico+YwGtcK0m2ima1YYkzzxzdnFcUk7IA3aB
	 7V4kK3E7/Pk9w==
Date: Tue, 15 Dec 2026 09:36:33 -1000
Message-ID: <c6ccfcb7f336f17a9567258b36df57f1@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Jin Huang <studyjinhuang@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: Re: [PATCH] selftests: cgroup: fix pipe fd leak in test_memcg_sock()
In-Reply-To: <20261210010125.723547-1-studyjinhuang@gmail.com>
References: <20261210010125.723547-1-studyjinhuang@gmail.com>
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

On Wed, Dec 09, 2026 at 06:01:25PM -0700, Jin Huang wrote:
> test_memcg_sock() creates a pipe for each tcp_server child it starts,
> through which the child reports whether it could set up its listening
> socket. Two error paths jump to cleanup without closing that pipe:
>
> - if cg_run_nowait() fails, both ends of the pipe are leaked;
> - if the report cannot be read, e.g. because the child exited or was
>   killed before writing it, the read end is leaked.
>
> The leaked fds stay open until test_memcontrol exits.
>
> Close the remaining pipe ends on both error paths.
>
> Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-fe34da2e-65ed-4efa-8c39-30afefad3e4b
> Cc: stable@vger.kernel.org
> Signed-off-by: Jin Huang <studyjinhuang@gmail.com>

Andrew, as we recently had a conflict in this file between -mm and
cgroup, do you want to take this one? It applies cleanly on mm-stable.

Thanks.

--
tejun
