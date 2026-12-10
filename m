Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895221;
	b=1UpRpo1VWTkpyjuZ4UihgDzGg10dQT5j74lfuOAC7qmHUtZNtF4jTB5YxfWOmhxWebho
	 qUGwln68uxzpO3n3OE98vFPhoVWH/CtjVFZ6ZnmK3xLfVXbTzEwyITXOrYmuMurSa5Jzn
	 s8J08NXoGrTZtRKxMPcaJTZe4s/pRiLr+FkUqRWMJlTnreAbHVQz7rlSvzl/L8UlmpV9b
	 YSE7w7INfVBuYJZniYCk3VM9WW5yi8di9lhwfZHUJRVRLDJVKUDDSamut2mJiChKN8moA
	 Oa7u7cbR8N4uKEcKmg78GceQ2tJyJjEait/PGzG+nVb59PD0O+A69aLk1KDyEXVsIHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895221;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=dpIb3umezz1RvQpZ68dIXaJyJTplAkRR24VNeKlkoJ4=;
	b=Q7q8RqsKwhQTJJA2O/stkgXJ1WweAYHfOiH+gbXmfL+tDOeliWc1Ef5xdQaAtqZ0z71d
	 U0srs1cpQg0tNiWnR5trNU5QBLoxUcidLzlh8Z+dQFNfatSlsdL8ItSQI57RaXbYSnj9W
	 ZBrtdjepENpcyeVTTC8tCZpbtUREd4nPXGgJSSI4WPMzcCHw3aZFqBB5VsQaXnqeY6uTr
	 bSOvJl4YFpjuqrkI8vGMpI6pUs7qt+rhpMrR/A4CTy5Xs0wCMGm0+0rM2LVQZLuFfHcbc
	 w4amCRKRaaRkkNw/MhITIpmbl89WqNj7tzF5U8T3+WBXnokeMOlhlT0UYLHqGKHg1NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eDl6HGFV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2222606A31D;
	Thu, 10 Dec 2026 09:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eDl6HGFV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 855C81F00A04;
	Thu, 10 Dec 2026 09:33:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895221;
	bh=dpIb3umezz1RvQpZ68dIXaJyJTplAkRR24VNeKlkoJ4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=eDl6HGFV5Xjy3yFb7v6ooieqDryEAy8ku9Do3hwWIZ+xxsEo1ArOS+zkaFCGVUOWX
	 17VcP5MvDcqkExsYbojTk5LN8mdSLOQP0Buwtq2geL9RcLJxWm80Un69o12v4bo2hn
	 1nhL2rzTLDa6J/X62mbTKQBoVOraAhDHdxDzwXcek1Sf1I2pqLaUkb3XsBQXjHdCct
	 7CvJi3KaEHi6jCstX0bNohrHHgmaEAIYS3aRqSMsi5zmSrtZxE5qyFQfrdqCyZBOcm
	 bN5Go1jKtqjlig8iGrGI8ColxmU2ZBWBdUOJIWldk/Pym1z3t6wgsHXs3RWMTFf7Cz
	 ZASa5NYeiQ76g==
From: Christian Brauner <brauner@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Chengming Zhou <zhouchengming@bytedance.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Reinette Chatre <reinette.chatre@intel.com>, 
 Babu Moger <babu.moger@amd.com>, driver-core@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org, 
 linux-kernel@vger.kernel.org, kernel-team@meta.com, stable@vger.kernel.org
In-Reply-To: <20261203113949.1415267-1-shakeel.butt@linux.dev>
References: <20261203113949.1415267-1-shakeel.butt@linux.dev>
Subject: Re: [PATCH] kernfs: check the active count only before a node's
 first activation
Message-Id: <20261210-feuerzeug-lieben-anfragen-1cd14c90c7e8@brauner>
Date: Thu, 10 Dec 2026 10:33:36 +0100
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b

On Thu, 03 Dec 2026 03:39:49 -0800, Shakeel Butt wrote:
> Writing 0 and then 1 to cgroup.pressure hides a cgroup's pressure files
> and shows them again with kernfs_show(). If a PSI trigger is written to
> one of these files at the same time, the show can hit this warning:
> 
>   WARNING: fs/kernfs/dir.c:1480 at kernfs_activate_one+0xe6/0xf0
>   Call Trace:
>    kernfs_show+0xa8/0xe0
>    cgroup_pressure_write+0x17c/0x220
>    cgroup_file_write+0x17f/0x440
>    kernfs_fop_write_iter+0x20c/0x2d0
> 
> [...]

Applied to the vfs.fixes branch of the vfs/vfs.git tree.
Patches in the vfs.fixes branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs.fixes

[1/1] kernfs: check the active count only before a node's first activation
      https://git.kernel.org/vfs/vfs/c/38b65714c72c

