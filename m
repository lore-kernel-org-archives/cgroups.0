Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507947;
	b=0zaTHaeQqPvn1xHf+X6O/8Jb4t0ibUeegh60gep1h8vsoqRfxZ9aevTSGYcYXEN0CzVi
	 a122Wec590/RzP/rNbikgCKJRsZXej7EYaUkHT5AdzeVnKEJDKsR5EI80hvU/J6q96Izz
	 nrkUaW6cY/GT2XXIO0YJN+CEqq6dIn0+9pBz22w7zOrkr0SpJYZ0F9cuXV5Gj85/2MSHv
	 GyAYFIoi01hFUFPSHHgrBBdhMIIA2o32KiIPWqqvwpgaQRg74SJH1q3bo05Y2hbVaw/PK
	 gS70vSuk8EmTDPwyDlX0tdNfR2P4TozSBx9+zzvjq+T16+Iq+t1DLV+24+wPz3a+HUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507947;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=S+23DuAu+DXOrw0DTUI2B45KXY9Hcfhe/c3PokCjlBc=;
	b=y+G+PW9g7bkUJU2XP4pNZkBlUYKu8vlDpHsto+3YwqyS3SU8HdaiDu4fZ2m6TXpuOR0H
	 CxY3EASNYncJBHcdF8aYvePRkoT9x2Ys2Q4J4hPBUuwdyw4Xk7odKtT2gzczmHAVg0lly
	 sBhB3fd0jqwfeQArrfurMKyemE+VVfAHVySelI16g6ilVreO6kS0MYTfXxe2SRbw94OS6
	 TKHDGFDY9GM5QMya4wGTvrNDfjdCEVioRLjRNyFWRbWuXNp083Scy0dQ7c9e2PD3OSSq3
	 bGEU1nSpKVx8KHLMiwynyNQdCPFEuoIxPdUHVl2sLV8XsjM5aga2M0lLbqbXjVjucWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c7Pl/2LK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C1C606A31D;
	Thu, 17 Dec 2026 11:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7Pl/2LK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BB2D1F00936;
	Thu, 17 Dec 2026 11:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507946;
	bh=S+23DuAu+DXOrw0DTUI2B45KXY9Hcfhe/c3PokCjlBc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c7Pl/2LKrOCiaaIsOhX88VfmbJ8BIQ0j5aABtdoDZHi0rbuyCV+GfSzm8PVH2iYD2
	 DksM/cQCCEdScRjz/okAqL8VMF/s1s4HiC0pbHpwDcpNR62jck+AtiEqL+2HGN1bXw
	 1Gp/lEiyFjHBbCM3D1KlKn7hBGNrPUBfDTsQFeq+XaCORH+q/FAvtIsOjY1qDe2VUf
	 XoZSwbbNRUG0zf9c9gGjzkWgMg8+2gQkvA6hdzLCMWgb3APm/CoamnQLR+NwCP9Lj7
	 EYWT5AzYUFiKerx7qp8R/tWijx0hIiqGrgjNwhvBOqgYL+lLL7wZyDOvSUk5MYI28T
	 zS7m3Gwc8SeQA==
Date: Thu, 17 Dec 2026 12:45:41 +0100
From: Christian Brauner <brauner@kernel.org>
To: Pavee <pavee.zheng@gmail.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Tejun Heo <tj@kernel.org>, Baokun Li <libaokun@linux.alibaba.com>, 
	Liz Fong-Jones <lizf@honeycomb.io>, linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] writeback: pin bdi in inode_switch_wbs_work_fn() for
 root wb
Message-ID: <ayPGASnT_q_8MzVm@so61>
References: <20261212-writeback-pin-bdi-root-wb-v1-1-7d677ac2f421@gmail.com>
 <20261216-unmoralisch-fehlalarm-hierbei-247a9f159fc9@brauner>
 <CA+razEM8aBaEDTk-rt9J3FCSkrV9gfHVNgMCxppiJkZtZBjaNw@mail.gmail.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CA+razEM8aBaEDTk-rt9J3FCSkrV9gfHVNgMCxppiJkZtZBjaNw@mail.gmail.com>

On Wed, Dec 16, 2026 at 11:30:23AM +0800, Pavee wrote:
> Mind updating it to:
>
>   Fixes: e1b849cfa6b6 ("writeback: Avoid contention on wb->list_lock
> when switching inodes")
>
> so v6.18+ gets it too? Happy to send a v2 if you'd like the commit
> message updated as well.

Done. No need for a v2.
