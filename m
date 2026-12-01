Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138936;
	b=a3ohh6q42UujAktJ8yZ8P3QZreJYoowOzVvc28sv1EGNIgsMmW07hPpdjTyg0uaHA6uj
	 8JkHlttdHieEtELANELIzRDLhSuFbx0MwP2sL/r3HTO7b6tJozACLL7MZoWEB3Pv+hg8A
	 +oTFB4v4EaI58JzPLE+RnF9nQ3ZqiqUJU250P/kRWCjY5aveBa+wf/a/k4dab2pfOyWh2
	 voPiq/vTcYBOQJ82ATgkQF+Fpqd4Be3PzeywY6PnvkDhyAbODgTgS0lPd8aAwSam3t/JS
	 vYhwZs1LOG8lOznctosOqexHrBlq8EFt10Dc1ptmsbHdSE8Gvx1zaOxZBC4PAFG/21g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PMSDKv+MvoLN1Pd53fPm4tuEi3hha8wpyhex5YpxkUU=;
	b=oFGK76fL8CnSbYiU3oBG46SH1Vzxfmxab+5fvI30FnzooW/Way/097bONaTzugnWUlI7
	 g5r3NvGN0EfHA04VPoHRdnyzhmDuhqk4/ANvn1ew1TNRc2tNWffIpT9o5k0BJwnONxcx9
	 t3R2EHbzD6JXQW6WTpnAXhFwuW5+S9SO2UviJ44PGaLqaGJ999vJvnubhY6MhESqsO3Ef
	 ZrPmT9YRy437v0wveNrOszsA2JvuFcyXH5++CEmzsvj/Qx1JjqdKk7PnzsjrQ1Vnir/Lh
	 TkllyQGv1OG2IEWWBjkTlfi70zUW/uFeyKOa7AJyxFc8k3Fo1qTmVOkwPq78zZ9uE4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=jJV9mCwC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459CB606A329
	for <cgroups@vger.kernel.org>; Tue,  1 Dec 2026 15:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 459CB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=jJV9mCwC
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so10062997f8f.1
        for <cgroups@vger.kernel.org>; Tue, 01 Dec 2026 07:28:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796138934; cv=none;
        d=google.com; s=arc-20260327;
        b=AVV55h5J+c+61/vjXM0/YSPGQRWXaRERwiUmYoCav8oi+x09e03A8xiXja+JZCG4c9
         a5SivSUplu3af7lx68wh3SM0g1NoXqZORXTvRwjcRhJNX/cwEKmfPXFBfFOA2yDVNBv5
         ttLfmRTnpJ1XF1oWg88MyCZOqdlZt2OWAU39juELjLBC8/CB3eu+bmaR+CpWrjVT3V8K
         JbGdbHAt3WHBi3cGZKz2RCnpZdAJTHZ3GJIMuefbs54TLUfjGIEMgr+vl5Mogbp66M/B
         ul7xfaY/CShc1888eKhCWaBE+1OsTOxcKh2665j7Ahd4UDXptmxdsakBXw5s8JvcBdYs
         O+zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PMSDKv+MvoLN1Pd53fPm4tuEi3hha8wpyhex5YpxkUU=;
        fh=WV4A3V6hIVXt1zXIYX/PqgF7AsummImM5bIzeG9op4g=;
        b=kGvYUVfO3R9R65+tFVzIhjzFARGX3VM/wQ41Yt9nJNQauVLuNyPcUjXjjSD+L3LohM
         qo/iW3BX/uPfRPm9EL2LGIb0J/FHj5vu9ntheawxJWE0et0WfTcVPR37hy0j5+/EbXte
         YY7IIfog/pAYDIsAiwIQPKnENqmrvOTX35cQa6r/IpcozkrOE/6a/+uDryDjttjUJMvv
         CEvO35+LB8tfn8vMD47ZwqWGjVbO3JT547ms7hpVAoYK49IUFbIVx+aZ0QzmbkL2ybGZ
         gXEgPNQMrKmoMWZ7ccxpFcL9AVfOy20KEPs2B+g78/yAqBPBOrxvDSQXTrHALop+Rr+T
         J8tA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796138934; x=1796743734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PMSDKv+MvoLN1Pd53fPm4tuEi3hha8wpyhex5YpxkUU=;
        b=jJV9mCwC4YC5EYeYyTeyYlTDvxT/nq49+gjyKx21OPL+gKyOvX0Nuo8y6KEtiipk2D
         Gf8258kiczZU1o73hq9UPOTTu2JAdjj+y54t4fnIwIqv5oLaHq3EB+UFcgf6cU15/Ebl
         g7zUvPciYtYv3MPlzuX/4Od5aY+lcboU2X3UrbkbXgv2MOiB7y91V7M1qMlGWdsim7CL
         A5tvBFUZVu7KSaEESCdeYqVp9CxtFyMoZ53Z1YXYDQpPXLwXFW6L7M1UkgjQWaRC9dF9
         7WP6+Ryfa1kXGMeLyj2L/T+JKwvRF6gk2izC5w1httgjcFOWsWX40NOE2Lu/7CcTzErr
         8+jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138934; x=1796743734;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PMSDKv+MvoLN1Pd53fPm4tuEi3hha8wpyhex5YpxkUU=;
        b=QWhm4/gBC4yxfeq5M0ENsLe9770DnLN5ryIMBCLL5AaZBQVO7b/F1RHGWWOJKolfYU
         u37WdlxllTQxgEgEa6OAXT4fqnLSpeskha7h7aKqHVSR19+kL6w/IW3ifEFiDgCDPfAq
         r8p6jc3GpVOp96f4kidGMTczkzTjEHn1XJihR7iG9fXdfL2SZbIp9mE+zmvZ4SEi4KNg
         C3cucrOayhtOo/SvwrhJMW8aCImInVpB4bJZNDjoyAST66UacfmvF1mAHel9m2hqrGbb
         OsSjNsRznsoP/NejGF7lUKnNqkShgjr6yg1adZ31al+NcqARteW8I8IhYRfZ9b1JUqiX
         AKlA==
X-Forwarded-Encrypted: i=1; AL+hErERUUCwxhQimqzCirrIA8jZu83rhVHkqFV5HtLs4OtWV7dpmp1ciG9ygZl5q+ecfshpZghyGoWO@vger.kernel.org
X-Gm-Message-State: APuU4Z8fEe1Nyr1svSaYmbmwaZnqxx+Y+BvGaPGnEZxXDSBX5px440Hc
	cwSeYGC3iYyck4LeaMOPZFLf/HY2Ax0mw1uD92wVlZ6hftZa/BDjhzwywqkToGbmIQeAujzAn68
	4m4D5l61EdHYlYZOXEbZK8O4Io+FsuNc3DSpETT8WRA==
X-Gm-Gg: AZFdTZcZhau1DwJyEWizxez8txujuiNkK64PZz41WSgzaet5HvB3tivcH/5ei2urw+W
	PXVLqtT5I9Dr0nTPnRPc/gm0Ilg8yQRgI8NMKdUG5YSBn9c1ZeG9D3ntrnksKwmKOO6xOXw752y
	hlEaruQMgbGjKTdLx96h8rmkHKCF99rFmXsya9F6CC21bKDlG5BCDhrguyswU+AoBtmfi15CPUG
	lD/iovvpUTFfMZNnGrBzZ1pCkhYPLi8rYN2Qc5KopdejjzpkWzq11lVkfxKZ6oTkcId57NYxiBG
	U4KiTlSX/F4jE4gx13K+F/N8KdxunaB3G8OUp2rTdgVSv0K7f1FaReQPo9JOxzMaoMtfjd3OZED
	hG45XGkrcTuS4mzDaY7f5Quh4zbOtNvV53Vtb6fKmfQBPiH9S+K7iVTd9zHh/yzZoG5F8DFZJLn
	S6x/O3Aupc4TDybfdTGt/qAcJIcnjRehstYAOgte3sl1efErJMSwYowVA=
X-Received: by 2002:a05:6000:4b15:b0:4bc:ae6f:3b64 with SMTP id
 ffacd0b85a97d-4bcae6f3c91mr30948534f8f.13.1796138934058; Tue, 01 Dec 2026
 07:28:54 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130143609.269283-1-tanchi25@mails.ucas.ac.cn>
In-Reply-To: <20261130143609.269283-1-tanchi25@mails.ucas.ac.cn>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 1 Dec 2026 20:58:42 +0530
X-Gm-Features: Aa3M54oRqz7lTT9KTIjfc3-ifEG_InMJwvnD6k34IeNWLAYRof6KJXaEONdaBbg
Message-ID: <CAAhSdy1kUxK2_LQYN1pDj6QnnsnL=2BKGRuzroMCKOBp=MG2pQ@mail.gmail.com>
Subject: Re: [PATCH v3] RISC-V: KVM: Account G-stage page table memory
To: Tan Chi <tanchi25@mails.ucas.ac.cn>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, tj@kernel.org, hannes@cmpxchg.org, 
	mkoutny@suse.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, yosry@kernel.org, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	cgroups@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, lkp@intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 8:06=E2=80=AFPM Tan Chi <tanchi25@mails.ucas.ac.cn>=
 wrote:
>
> RISC-V KVM currently does not account G-stage page table memory
> in NR_SECONDARY_PAGETABLE.
>
> Use kvm_account_pgtable_pages() to account for the allocation and
> freeing of the root and lower-level page tables, including those
> allocated when splitting huge page mappings.
>
> This makes G-stage page table memory usage visible through
> SecPageTables in /proc/meminfo and sec_pagetables in the cgroup
> memory.stat interface.
>
> Update the documentation accordingly.
>
> Tested on a RISC-V KVM host running under QEMU TCG with Sv57x4.
> The observed G-stage page table memory usage was:
>
>   100 empty VMs:                         1600 KiB
>   8 GiB sparsely mapped with 4 KiB pages: 16448 KiB
>   256 MiB mapped with 2 MiB pages:          36 KiB
>   After enabling dirty logging:           548 KiB
>
> The accounting in /proc/meminfo, /proc/vmstat and cgroup
> memory.stat matched the expected values and returned to zero
> after destroying the VMs.
>
> This reimplements the work originally proposed by Yosry Ahmed
> in 2022, adapted to the current G-stage MMU code.
>
> Link: https://lore.kernel.org/r/20220426053904.3684293-6-yosryahmed@googl=
e.com
>
> Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Queued this patch for Linux-7.5

Thanks,
Anup

> ---
> Changes in v3:
> - Rebase on riscv_kvm_queue.
> - Move page table unaccounting to the RCU callbacks to match
>   the deferred freeing of G-stage page tables.
>
> Changes in v2:
> - Use the allocation order to calculate the number of root page
>   table pages, fixing a Clang warning reported by the kernel test
>   robot.
>   https://lore.kernel.org/oe-kbuild-all/20261126015340.s7bzBtEB-lkp@intel=
.com/
>
>  Documentation/admin-guide/cgroup-v2.rst | 4 ++--
>  Documentation/filesystems/proc.rst      | 2 +-
>  arch/riscv/kvm/gstage.c                 | 7 ++++++-
>  arch/riscv/kvm/mmu.c                    | 9 ++++++---
>  4 files changed, 15 insertions(+), 7 deletions(-)
>
> diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admi=
n-guide/cgroup-v2.rst
> index 9e3c67b02ae2..c79d6432ecc3 100644
> --- a/Documentation/admin-guide/cgroup-v2.rst
> +++ b/Documentation/admin-guide/cgroup-v2.rst
> @@ -1591,8 +1591,8 @@ The following nested keys are defined.
>
>           sec_pagetables
>                 Amount of memory allocated for secondary page tables,
> -               this currently includes KVM mmu allocations on x86
> -               and arm64 and IOMMU page tables.
> +               this currently includes KVM mmu allocations on x86,
> +               arm64 and riscv and IOMMU page tables.
>
>           percpu (npn)
>                 Amount of memory used for storing per-cpu kernel
> diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesyste=
ms/proc.rst
> index fa7a468e8edf..cd1a74da287c 100644
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -1208,7 +1208,7 @@ PageTables
>                Memory consumed by userspace page tables
>  SecPageTables
>                Memory consumed by secondary page tables, this currently i=
ncludes
> -              KVM mmu and IOMMU allocations on x86 and arm64.
> +              KVM mmu and IOMMU allocations on x86, arm64 and riscv.
>  NFS_Unstable
>                Always zero. Previously counted pages which had been writt=
en to
>                the server, but has not been committed to stable storage.
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index 66e25b6b4743..241f4c19ca18 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -24,7 +24,10 @@ unsigned long kvm_riscv_gstage_max_pgd_levels __ro_aft=
er_init =3D 2;
>
>  static void gstage_free_page_table_rcu(struct rcu_head *head)
>  {
> -       put_page(container_of(head, struct page, rcu_head));
> +       struct page *page =3D container_of(head, struct page, rcu_head);
> +
> +       kvm_account_pgtable_pages(page_to_virt(page), -1);
> +       put_page(page);
>  }
>
>  /*
> @@ -182,6 +185,7 @@ int kvm_riscv_gstage_set_pte(struct kvm_gstage *gstag=
e,
>                                 return -ENOMEM;
>                         set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
>                                               __pgprot(_PAGE_TABLE)));
> +                       kvm_account_pgtable_pages(next_ptep, 1);
>                 } else {
>                         next_ptep =3D (pte_t *)gstage_pte_page_vaddr(pte)=
;
>                 }
> @@ -379,6 +383,7 @@ bool kvm_riscv_gstage_split_huge(struct kvm_gstage *g=
stage,
>
>                 set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
>                                 __pgprot(_PAGE_TABLE)));
> +               kvm_account_pgtable_pages(next_ptep, 1);
>
>                 if (flush)
>                         gstage_tlb_flush(gstage, current_level, addr);
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index dee36dc77c8b..e92d564f9c77 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -802,17 +802,18 @@ long kvm_arch_vcpu_pre_fault_memory(struct kvm_vcpu=
 *vcpu,
>  int kvm_riscv_mmu_alloc_pgd(struct kvm *kvm)
>  {
>         struct page *pgd_page;
> +       int order =3D get_order(kvm_riscv_gstage_pgd_size);
>
>         if (kvm->arch.pgd !=3D NULL) {
>                 kvm_err("kvm_arch already initialized?\n");
>                 return -EINVAL;
>         }
>
> -       pgd_page =3D alloc_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO,
> -                              get_order(kvm_riscv_gstage_pgd_size));
> +       pgd_page =3D alloc_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO, order);
>         if (!pgd_page)
>                 return -ENOMEM;
>         kvm->arch.pgd =3D page_to_virt(pgd_page);
> +       kvm_account_pgtable_pages(kvm->arch.pgd, 1 << order);
>         kvm->arch.pgd_phys =3D page_to_phys(pgd_page);
>         kvm->arch.pgd_levels =3D kvm_riscv_gstage_max_pgd_levels;
>         kvm->arch.pgd_split_page_cache.gfp_zero =3D __GFP_ZERO;
> @@ -823,8 +824,10 @@ int kvm_riscv_mmu_alloc_pgd(struct kvm *kvm)
>  static void kvm_riscv_mmu_free_pgd_rcu(struct rcu_head *head)
>  {
>         struct page *page =3D container_of(head, struct page, rcu_head);
> +       int order =3D get_order(kvm_riscv_gstage_pgd_size);
>
> -       __free_pages(page, get_order(kvm_riscv_gstage_pgd_size));
> +       kvm_account_pgtable_pages(page_to_virt(page), -(1 << order));
> +       __free_pages(page, order);
>  }
>
>  void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>
> base-commit: bd68956997dddcc3b1a7dd2fadadf584529027a1
> --
> 2.53.0
>
