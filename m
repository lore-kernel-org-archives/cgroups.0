Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651718;
	b=hgEe+v859JE2AcFb1ice6+WqPQuQ2fuvEW2aw9ZCDxebo2p5QdxB4Ek6u06BcyIlwZ4N
	 jSzGnzrLPpqyXjvoHM15xry8BGikTpbgfFosUcYHC/zmbV7wFHc4gzGN6MaJ/mbD95pqn
	 v5vRGWPGVvcinkMYJCTedKiHee1VeiGpi9OzMLQ9StrL3v3flt3MKJMXRBFELFkhYxZtn
	 yyI7Asx29yuRclEj7lZo1rfFxRIN/DyBpnqyr0M51D3tkzU6YFwdOwoPAWTH9kfLCuXoK
	 sScu+MD8USyK4pPRhYLMxqDaQBS4SuLHlv+4CBqqttTFmywN1Hcw45kytvDO2WfWVMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651718;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=W1cHSDg8LDPMkyTp0VWjt+XmFkCO6OrWPCEGKI/HOfQ=;
	b=zeCa6FD+croCrbAt70/hijLAWGBibHDu8Wibpgx2NpVk6wAGYUHXhlKbeQTxaeODg4A6
	 g+EJSF4q/F896uai2VgtDXKihzvl3vkifwPlOZNMl6Vg0UDKmgwlmJVXZALPF601hoGz5
	 1/WjqLAocxYgZ8Fe8Xgltyln+3uCW5s81J3Wmk/gt3cDopogLlB8WgFJ+Um85qXsAvYfD
	 uzYbGhK3bfzLs/AJ0AvCmNJgrm3G5zJ8Q+ED0y7hcO2pwl4R9S78aaho7NLktYwID1jgw
	 MzM3u0jKnGKo9ZYr3k3H3JkowT53JkPNG2VhT+/iY7nh9Mxmo+EbrDy0q7Uz3cIeXPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLfFacNE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6762606A686;
	Mon,  7 Dec 2026 13:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLfFacNE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F219F1F00A10;
	Mon,  7 Dec 2026 13:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651718;
	bh=W1cHSDg8LDPMkyTp0VWjt+XmFkCO6OrWPCEGKI/HOfQ=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=CLfFacNE8yO+eMOem56MhvMlGoLtEKO1uKcwjDSKGw+930VBbE77r6tOs0kBhHEYI
	 kigd66nB7/nGgIZaowNsIiro8PclA+5b6GVQUVj1VatIvfdXRHtak45yv2X8S3GLIj
	 h8KmaiEfMmziF7+1O1yCsK0vAda7B6fWoD1ijjHDoLV2mcxzMSoD35uZLOaKE91Hjs
	 FeaThni+2w5ftO24b8380a7LZ+lf7sHgSgwB6RbzqYmvswDNmorVqML/WPJYPhN1Ny
	 SnydJYBfoAu3z4/Tt7Lkxl7XTV4yM2hNlSJYkatYV/4r3wCu/ZUFoFScmFME/LfC3/
	 lxcZPr18u+nSw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 774F8780043;
	Mon,  7 Dec 2026 08:55:17 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 08:55:17 -0500
X-ME-Sender: <xms:xboWa2lc2GCWGfKOes_QTfTL3P98q-Hv2n7O05OQmM_FFGIV9Vo9vA>
    <xme:xboWa4qCgLmGxpaxCYf4h8z382e5hL1tn8D17YIPtriWuHF2UtKUnZKiCzrMwlPGO
    GR3n4N75NAfajYjevzOxOsLsZeV62kNBKR4tK_W1iv0HN1G1TIB734>
X-ME-Proxy-Cause: dmFkZTENuoeyBEXF/SQ6CW261cBlMxU+y9T2p+HB/Di3VpdWFC4XeIc590bdIQ70CD6Dvz
    K8Xxi1Bj8VEdHPZCxBu5KUZyzQAvDcNQcGnaAuOynXCmWYi2x4DfJG7f74gSAUlHiqm6ty
    +CPRTPhlTSUndRWirr3fWSpII1FBj479Q1WR23IIEdEc93/P06oiR/XYNuWj2cV9Gd+t9W
    fTP+ykhk+1bs1K0rz3mY1fs7ofvzZ7BJMVrvN81+Z2J5tTiJ/cecshdZoYKsqm236gYFKn
    O2McfqmBbDiJyq02waRlDyapHH1OGmS/XMRFExe+PbHRTxrdyEkMFi3FKvxBuJ0i1Pg/mg
    MhIyEB+i/B+nHREnl7a3Dw8csHpXHjc7RpEjMkLwl6N44FCtIEZ1cOVxf6L/HA1kZObzZ+
    RlgPSWXnT+1JGlI3F6jRkWXSgz7NQ6WUMEpSuM9cCYbbypEd8+hmi5VhRqtpC+LohLArT3
    kKluVg0Io8O4SpqMdNK645kxofQperRsEZ7JnEdRqBQ14fDD4QsCLw3zrtJk7AoidSrmPM
    XHyOn7llfGVXZW5NDzyF36DoWYP1aOsYMAHfbQAB4j1N58uIv2TXjDewM8QvQxWvCteeJG
    bpVzWAi65sNaraWMgk42RXYbY0q58VO72AwRkjoLgQ8WzDl1NWfst2lf89Uw
X-ME-Proxy: <xmx:xboWa67XSOwyUI7TH-mTlGk3xBdO-wxDUkR76W1C6khWmCePVvggWw>
    <xmx:xboWa2PNK2K8tUhorDJtgSWcVgRH4WTKxWcFlDpt86LzKx64tT3xfA>
    <xmx:xboWa4LCRHViqaalVJv2yyfYeExdqoeDVoC1oiohGS3ifWqB2WCYQA>
    <xmx:xboWa0GzDDrvEVJwsGWJfbGetjhYtiBcmHAweRRPtUlPCSs-zQwJFA>
    <xmx:xboWa7zV8VtpJthbBJaQw6uLL9nF9FBI4Q5wEXoOVnmyeYOUvbdQKaEy>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 34D6BF60088; Mon,  7 Dec 2026 08:55:17 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AR6ku7CceNdF
Date: Mon, 07 Dec 2026 08:54:57 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Oleg Nesterov" <oleg@redhat.com>
Cc: brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 "Felix Kuehling" <felix.kuehling@amd.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
 eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
 martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, sched-ext@lists.linux.dev,
 cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Message-Id: <1796578874.1.2887.0@kernel.org>
In-Reply-To: <axWGOnzsTXMjcyRj@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <axWGOnzsTXMjcyRj@redhat.com>
Subject: Re: [PATCH] introduce signal_struct->group_leader
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sun, Dec 6, 2026, at 10:58 AM, Oleg Nesterov wrote:
> NOTE! the patch moves cgroup_task_free() from __put_task_struct() to
> free_task() to ensure that signal->group_leader still has ->cgroups
> even if it has alredy exited/reaped but there is another reference
> to its sub-thread which keeps ->signal.
>
> Is it fine? In particular in the err paths in copy_process() ?

The error paths look fine, ->exit_state is 0 there.

The use-after-free that sashiko found is real.  The bots hit it in
css_task_iter_advance() with KASAN, and it's gone if __put_task_struct() calls
free_task() before put_signal_struct().

> Is it enough?

BPF task storage can't wait for the last thread.  If a BPF program keeps a
thread in its leader's task storage, neither of them is freed until the map is
gone.  It works if __put_task_struct() frees the storage, and
bpf_task_storage_get() refuses tasks with a zero ->usage.

The bots didn't find anything else.  The ptrace, pidfd, cgroup and BPF
selftests work as before, with KASAN and lockdep.

-chris
