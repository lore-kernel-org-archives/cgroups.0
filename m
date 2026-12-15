Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368555;
	b=uiN7Y4EvfNmt9UkF/6ISsk/bEeXaYQk6ClcqAK/0RRJgwR5J/Si8h9CcrW1tiUspXlt/
	 s15Vd3GWzejTPdINxkBHQkbGvry0ZAwEKwdCv0hNjDq7ERxtGsgYrA82uHLLCOGrzCEOe
	 SFUJzJmGOGwieLAEJpSh61LDXZkDMFNmbiyQePV1eeKc587a1HGD+lSE1Pw6rHqa66fr+
	 qypd7BxXJVVI5um5ECmp0VEl/5HXD498hcX3j2WBLIJydjdnVaL9YiRBA4eiK8mLVvHSR
	 WSO3yHEz05wQbDqARXTjdKDhGJx9bnZJOUMhDGqFFFOZVMJ1iZOP7Qrl3Y4Fy+uB3xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368555;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=A3uBwy3E35QNc4pctSg4cjOZLwLaL4YTz9StGdNYLF0=;
	b=IrcWie+/F8TPqORkXMoKY1j5LoOxdWctqtUizdn4KGZiPX4R80gsN8OsSRnWuUkCc3Q6
	 Z7gn0TgiDaq8/ie1VmhTd5jW5tc7H2U0QuB7y8vJjybR54nSvat3a5LzgpGknI9WCDDUA
	 c17O5s2AE1yKl751VAspnEwel0h01EVUXGYwx/dTc/PXkjWpGnn+4ysWT/hm3qOiT3LSr
	 DCRH7Mo0e2FzzUlczapP7bw7d+OXCC9ugmzJL5AEC8gIvxMuyKgAu05aZ2fLIyEqneXuc
	 4W7daRZ0x1WSEg+5uKyry4U7bSOFbiN2gZSBDVCltzPMLdXaqjGXamvVR1qOJMNBSAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+9luetS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A92B606A6A3;
	Tue, 15 Dec 2026 21:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+9luetS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C23801F00936;
	Tue, 15 Dec 2026 21:02:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368555;
	bh=A3uBwy3E35QNc4pctSg4cjOZLwLaL4YTz9StGdNYLF0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=P+9luetSkStnuBmC3S2za3hdM/NVU4gdpANUFKKfjIK0h/XepsliT8Hv/okb2gGkW
	 GiTNqmoTO7BmUyRYxcxknUTUYeb1/bZmOJ/dIz1fUNLRoQQBVrXp2xRm1hhuckpoaM
	 31UBVhqeKm1RXqWq5hjf2PJR7x4gXcdgGXjVGCgm1kb6yRlL2NuxmZSurFK1dwLgow
	 KIAOmGB8AhTAT0MofntrQ0nigapXsorw5ghXmYRSExRRzcAu/k9M7H3BpnGYUpoLXE
	 8y1uU2ml2EqlWhUQgfkDmYSp2zJLagTsDQXeIknLev1bvmNxztbvtsCMqx1r5QJCEt
	 n8N5dUy7I4tsA==
Date: Tue, 15 Dec 2026 11:02:34 -1000
Message-ID: <1dd6da5f56a33902f81eacdb9ea05af4@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Pavee Zheng <pavee.zheng@gmail.com>
Cc: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Baokun Li <libaokun@linux.alibaba.com>, Liz Fong-Jones <lizf@honeycomb.io>, linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] writeback: pin bdi in inode_switch_wbs_work_fn() for root wb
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
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

On Sat, Dec 12, 2026 at 11:08:06PM +0800, Pavee Zheng wrote:
> Commit 31c1d19ead2c ("writeback: use a per-sb counter to drain inode wb
> switches at umount") replaced flush_workqueue(isw_wq) in
> cgroup_writeback_umount() with a per-sb counter drained via
> cgroup_writeback_unpin(sb).  However, process_inode_switch_wbs() calls
> cgroup_writeback_unpin(sb) before calling wb_put(new_wb), and
> inode_switch_wbs_work_fn() subsequently calls wb_put(new_wb).
>
> For non-root cgwbs, inode_switch_wbs_work_fn() grabs a percpu_ref on
> new_wb via wb_get(new_wb), which pins new_wb->bdi until
> cgwb_release_workfn() drops it.  For the root writeback (&bdi->wb),
> wb->refcnt is unused, so wb_get() and wb_put() do not keep bdi alive
> (while wb_put() still dereferences wb->bdi).  Once
> cgroup_writeback_unpin(sb) wakes umount, generic_shutdown_super() can
> unregister and free bdi via bdi_put(sb->s_bdi) -> release_bdi() ->
> kfree(bdi) before process_inode_switch_wbs() and
> inode_switch_wbs_work_fn() finish accessing &bdi->wb:
>
>   BUG: KASAN: slab-use-after-free in inode_switch_wbs_work_fn+0xf9c/0x1330
>   Read of size 8 at addr ffff00000c632068 by task kworker/0:2/67
>   Workqueue: inode_switch_wbs inode_switch_wbs_work_fn
>   Call trace:
>    __asan_load8
>    inode_switch_wbs_work_fn
>    process_one_work
>   Freed by task 93:
>    kfree
>    release_bdi
>    bdi_put
>    generic_shutdown_super
>    kill_anon_super
>    btrfs_kill_super
>
> In inode_switch_wbs_work_fn(), when new_wb is &bdi->wb and list is
> non-empty (at which point every queued isw still holds
> cgroup_writeback_pin(sb) and pinned inodes referencing a non-root
> old_wb, keeping bdi alive), pin bdi directly with bdi_get() instead of
> wb_get(), and drop it with bdi_put() after processing all items.
>
> Fixes: 31c1d19ead2c ("writeback: use a per-sb counter to drain inode wb switches at umount")
> Cc: stable@vger.kernel.org
> Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>

Acked-by: Tejun Heo <tj@kernel.org>

The simplified version Jan suggested would be fine too.

Thanks.

--
tejun
