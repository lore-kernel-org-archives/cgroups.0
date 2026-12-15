Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375811;
	b=nmQXDURr2GW8nAfX2Su4t33wQ5YJVlx6l9XuUI37kJr4rvUqtDYIM1MmPMhAUJn5bTHF
	 C3Sl7IA1UTcGIVJVpPvuS2RLjbfL9MCKqL1V/qwIABxKU6QBWId6CfP9bzJjAbIzMxtZa
	 rX8WZCzIj7509fciE4hZMBZ6+PvsP3mzPbEdKHWATrFQWq/00U7yrZDaYY5FI/BCaJHtb
	 1UAaVH7WX3zrv4VbV+QgxO3rkFcCG1tW4sTVCxNULJJ8T+GAaVhT9GSSMgyearAN7hjn7
	 KBMW3SRQzIN8aOJhB54hqM1wFB2mAiVrM3Zp6AZTrf/a9L5lbTo5MgHk5zNjOkHxyWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375811;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=5NJtqJkMLqzd5epFUgxQjxXkwDNn+6Bqo/5Nmv0HpsM=;
	b=scDGS4eejRbKQGjNGsCu68l1MurWECux4oskVvmp55T/jrColnAqMEEfRExWWy0/4ujt
	 IG/7WkAUBp7G6NBMHe/XRoYWtq0/JCYOGmCItGhgmKR8/037TdPSJ3T2SZDIFogFAhrrp
	 AbHzonwDUXBxcda3op4RSeH5InIQN3p5xfZfiS5DTXz4zwG0ShG8uq111IVqu6NAVZHKB
	 EyodAxbHrEUMZJlxJkZOCw73q3cMRgzB4HI6cOe5fuZXqcW4vU/BdSMd9uzJhiDq2tV0E
	 +XqzAgZ7l0vgihxBvkwC0YfBhMBOGQ1JDEaHStfwsdLRArOWIlM5QLVfTkdXGqEXFhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYruMY2m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94646606A31D;
	Tue, 15 Dec 2026 23:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYruMY2m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C33021F00936;
	Tue, 15 Dec 2026 23:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375811;
	bh=5NJtqJkMLqzd5epFUgxQjxXkwDNn+6Bqo/5Nmv0HpsM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FYruMY2mV1nI5cY04daEcNW6GdS5axCwDTzJZu9o3/8i17cK7gzkvxVv84uLzLFaC
	 ulllBLB5+zoig1cQSwLz9w+DVdrZX43x5zTmIqxZcxum89Hf1dLQEZRWofgqBgavcH
	 aNRgZd61OMlvkmHlzXo4a1EubhNp3HloX6mbqajRmHkjB57xK0erG+CEfYyuh/xA8G
	 XUygsAgSdsS4YZiucsG38IFrp7pEqmhPc2wQlXkbB7m7rKkDyDPTWeW2WSasTcD3RJ
	 +LUVT9ElWt3+py4DOrjK/EKsnk5HwWPNEz1ueQKD9qZtPhXj5cV5Ln8vq5jpt7I5c8
	 qz0x2XaVBcRzQ==
From: Christian Brauner <brauner@kernel.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Tejun Heo <tj@kernel.org>,
	Pavee Zheng <pavee.zheng@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Liz Fong-Jones <lizf@honeycomb.io>,
	linux-fsdevel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] writeback: pin bdi in inode_switch_wbs_work_fn() for root wb
Date: Wed, 16 Dec 2026 00:03:23 +0100
Message-ID: <20261216-unmoralisch-fehlalarm-hierbei-247a9f159fc9@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212-writeback-pin-bdi-root-wb-v1-1-7d677ac2f421@gmail.com>
References: <20261212-writeback-pin-bdi-root-wb-v1-1-7d677ac2f421@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1290; i=brauner@kernel.org; h=from:subject:message-id; bh=A1MUYcA1F2FUaSG78Q/yXcbdbUPIsrhLCI9DZWA4iXg=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIcc8vS11lb1moTz0jJfB2tkS4NIWOradqdB9F OpRYILoAVeJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayHHPAAKCRCOsFbVPuyx Lbs5D/0f1V8lMB5YiwOkOPx90icZXusY5jlFNz0FjGR6Tg5wEfibjzcJ/QLsQq3PNpxREm6CLxc Ce5GXLzvDfF0x4FakZ7oEd+hUp9W0odtGEv3nQbiKZ8vxWan3J+PbgSNbE14M2vMzVO5AETJRNJ O0zOGCrhiuOCFYg9kF9g/Q/rq9oc5tLpnDWZz7J2FnOEZ/TAn/PooIxD1Rx56yD37zibEuoHqIz kNzKduiovMvYPQn73OGVY8LzJShJpv81Pq5xD+Ia3Gn5VP1AObR++Y7owcaZm7ItzSGORuNTC/W AnqWMzfZGfh9Q6+X7skYMUZt9nHa9/BU6Ang9PYojZT018RGQJgp9Yr6IShOMOpZg5XCoFAt57c xMomEcE7Z0RLNeL25SdC1iHFe3KKxe6vpqaoZkOlMF/GAnP7QyXxrnzGCqi8byt11IXzg1vz3xg A6N/9D1ndX8T7mTW+PS06onKUIIgX6B8llkrSRqpCtDpyHX3UlQsdTJ4AeOJBWaSkJRldB2GjKh 7Wta1Xm6qxVrfaQKaPkYuZfJB0S4vn8tjesj0x3D9o5SykIec2L5K6zk6T1ksuu5/I2QcO5FQQn DcbzoXbK70Q3UPvaq2koIlsdh0vXLmQxqFyvCx6LfGsPLJjMoaLfEPBlWtiNn060af2bGnCBM3K DNfhTfavUz
 cft+A==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Sat, 12 Dec 2026 23:08:06 +0800, Pavee Zheng wrote:
> Commit 31c1d19ead2c ("writeback: use a per-sb counter to drain inode wb
> switches at umount") replaced flush_workqueue(isw_wq) in
> cgroup_writeback_umount() with a per-sb counter drained via
> cgroup_writeback_unpin(sb).  However, process_inode_switch_wbs() calls
> cgroup_writeback_unpin(sb) before calling wb_put(new_wb), and
> inode_switch_wbs_work_fn() subsequently calls wb_put(new_wb).
> 
> [...]

Suggested fix from Jan folded in.

---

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

[1/1] writeback: pin bdi in inode_switch_wbs_work_fn() for root wb
      https://git.kernel.org/vfs/vfs/c/16deab5dda05
