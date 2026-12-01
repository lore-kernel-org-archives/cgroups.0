Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132397;
	b=HcKoED9U80Pv8X5st+LvWXTbK8XH1jxdlzhLKgplrGqBGmqxI/QW/90Q29H7KY2jFbao
	 pv5BdPHcotBFp03JbS0HDLtsQFjXi2RhsWUhACQwwZ8r3wMQeys+hUdH6gVQoQiiJ9/cM
	 sV2iLxIhfppvxCJIkcRt6x101jF7T31Gh/iFuUEb2drGp/KEqMeogJSrVetcfOU3+xl08
	 QZOyA7/xmOkLibJQRbIGfgMHvIz/ZjmJ7YxsbuEiTfIZzBBUMug2Tl7O1GxgW+3h0sQkn
	 D7B/HMMRXwBUq5UAyfc8WOx6s/9f48dMdIlicqF1EgoFh0ofIv5HMRgbc68U8b8C3oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132397;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=T9mfYd0iZEv1ioqtEZtexadwg4xYjeIAoeN/CJpS3xQ=;
	b=BHDy8fba0YSyOTUuFO2w5pUB5oaigD0UFt+v6aRwFOAyXgJnJRxMBHLOMKH5feM+c5H+
	 uWu01ZaRisFqw4C89ZHYWKXyHwBdmzdARErHXbf5vuYqe+cn8n+3WLsT2RyGHqXcTad+0
	 8RAZ3iCyX3Zup8Brw9wYJVhS4iRTaiO2mRkPnn6MylrKIG7g4fn0chl1LjlyegonuIjK3
	 H74Qn1duK1xbkWfYNhcxlsUkRpVSvXABaAijZ/iNC3j1Lb/ljlYJVz8fTwPbcLCpnQcbC
	 25x9G9mH4xhesX6EUG6SY7qRFCy9yrOpzUtztywPy1x3Y+Ac7c6iWab+ivuDfIbV36A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtosHI0r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1F5606A31A;
	Tue,  1 Dec 2026 13:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtosHI0r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F8A41F000C1;
	Tue,  1 Dec 2026 13:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796132397;
	bh=T9mfYd0iZEv1ioqtEZtexadwg4xYjeIAoeN/CJpS3xQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HtosHI0rCXPbE4j4OHVme3zAkrGD0ARCingtYoItMLeX/eXAmLJXxTeKwL1J0sMXg
	 l6mec2m483yjQx+VMP93Uk31BPljZISBhEtd7AH8cP7NYdNH72B8nVTZY7x526zG1o
	 CNf/nqmKkq9EFdZhHUB153dbPO0I0iAWAwNZOdXF3g8wPVpD6/hZShOUq8iwQ0U1ZM
	 KNbYjL6FzJCyNSHGe078xTtar1oNZCmvAXgHHjjlkZ4Ksl9v2uLzMe75WciD6g2X4k
	 9jkQ0VqdOG90yKclqritVJSEFeKSzRYDqvv2Oc4E63YPvOfYm6wVXryxdDC0MQZHD5
	 qAnGbd48k9ltw==
From: Christian Brauner <brauner@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Christian Brauner <brauner@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tejun Heo <tj@kernel.org>,
	Jori Koolstra <jkoolstra@xs4all.nl>,
	Meta kernel team <kernel-team@meta.com>,
	cgroups@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kernfs: allocate in open before taking the active reference
Date: Tue,  1 Dec 2026 14:39:49 +0100
Message-ID: <20261201-atomkraftgegner-hausgemacht-leinen-269ed042978e@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261119191923.2223993-1-shakeel.butt@linux.dev>
References: <20261119191923.2223993-1-shakeel.butt@linux.dev>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=openpgp-sha256; l=1387; i=brauner@kernel.org; h=from:subject:message-id; bh=nbLCgFc49HN+Dbpd6LYP+iQgGDrvD5Yls10vbG3Z3YE=; b=owGbwMvMwCU28Zj0gdSKO4sYT6slMWTznVNdeeR0ptH7stZv7wLdvGafPN/EJzZ5Wrb0njsyg TNMEmM/dJSyMIhxMciKKbI4tJuEyy3nqdhslKkBM4eVCWQIAxenAEzkjhAjw5Wv4o7irgcPfjyj dm42T8NqPoV3HxRfqT94uVrDnfOwWx0jw5GXqRtTJe3+v7v63ypNZEfsqoN6216p/etgKD4d/pr fnxUA
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Thu, 19 Nov 2026 11:19:22 -0800, Shakeel Butt wrote:
> kernfs_fop_open() allocates the open file, its seq_file and the open
> node while holding the file's active reference.  The seq_file is
> charged to the opener's memory cgroup, so in a cgroup at its limit the
> allocation reclaims.  Removing the file waits for active references.
> cgroup rmdir does that with cgroup_mutex held, so every cgroup
> operation on the host waits for that reclaim.  Deleting a netdev waits
> the same way with rtnl_lock held.
> 
> [...]

Heh, that's in the same spirit as my procfs rework. :)

---

Applied to the vfs-7.5.kernfs branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.kernfs branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.kernfs

[1/1] kernfs: allocate in open before taking the active reference
      https://git.kernel.org/vfs/vfs/c/8900b8b7e0d8
