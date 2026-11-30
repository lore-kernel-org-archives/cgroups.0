Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796014654;
	b=AkkSVqeP0n4BJY1Yt3MdTfRrhSxTEPkKaqMgHkdfVSq4d2pSal/vxIwzi8+sN0U6OT1V
	 iWfwCGH5+sF5zUIR4WAPyg9zFMuO/vX0b1yK3m4NoeLWXKtOATm4F7nBxuH8RKir0R7f7
	 3+ryfd+QzRAkh4U7MNNTtrbcc69TWKhGIMq/0K1LL5pSx4epMsE+6SZ30vNs+xkrB1Ud4
	 ebyGLFsuVs9eONmT9165fCHv3PxwMSpIL7eY2FkorGimmLNF49ScMplXXJrpAKrckRWr0
	 26EexqBtUO906eiYBXbHupj/Fvd8IVDBGA+zswIc+O33P3JIZsKKVN1rFMYccsw6P9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
	b=WvegnOlXgn9yXJkGon4ztGIkXg3fE1aGmsHu75QeDpjVNZ0TpiON+dCY39EOsp9kafYZ
	 OgnWh5FqMrb0slxlv07lgRu+BqHcWgaFNhdMc7CUhnXshwn9OJNFBmxK18rkGNCxptUCw
	 ujzXNjVa5AV6qoWzEbuqQrYON0AOGcNMOzobaiSbndbR198RA9j04mu1ia3hRRHHG2zQW
	 5opDPQurdjFLIJKeHfmlRnBbLaoubC98uj8tquKlBqXD86kMeQCy4J1UCo15E4iLBEBaW
	 iTsb79Vs98+HW8WLK0Z/KNfQ0biDkJTMWvTMAOf5FPwju4rlXbt8qBXRR5HeFPtoogw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=gHozJM9X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4228F606A325
	for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 04:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4228F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=gHozJM9X
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so6168273f8f.0
        for <cgroups@vger.kernel.org>; Sun, 29 Nov 2026 20:57:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796014652; cv=none;
        d=google.com; s=arc-20260327;
        b=nHE6BT/TW7fA42+njf7nOBpHCHCPLy1fCZ1D0yh0HOAK3qS6hM+q03PGsQfbGNRAUt
         sKh6tRLbfTDeyBJkMSNlg/PBv2E1MeetHz2IYZ/AziuWU67mcyQTkdOYDejQofyv/Y52
         JqTt5NSaP0VLSs4t3bCqL9Bz0MzCFFCPjYYsB2Sy+pRqvjknOdRcsqUgZSdKGFmeZkKB
         0cvt9dPhJAaNx5B0UMaRoMa8kgvoSGYEu2wZ0IKikbG1gyHOlXKXil6/TAktA5y7m2rb
         4OCL8Qi3b0DKBazbXoYGVJyw9IiLA2xG1fKtkQq1WOCHNcwRl8A+iWUBdEnVCcQ/GpdQ
         5CrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
        fh=YnHt/4i7XK+ibhqV3uKDbh+o3YN//XyHfPMM7qCRRAM=;
        b=BvoWCRc1dR+L/OLFzRQsRS8c9JelqLKEftvCoaUdEPQ1U3shmZk5NtXdP7aEM5AYyn
         9Heq5S+AqxEHHTZYo6w1FbhF0yc/VkNG2NURhLcrs19v74XkF6d3d73FH1B3m/lP8YiQ
         rAGyHT1SoAbsq25+srW3XLzzL4yr17dEwBzic/455sbRlz6r533FUBVsxT8bJ0841DEk
         0zPZKRLsLm9W95xnJ2s7FagDm8oXbMpYxinQ7IbxK/MsV5kMY05j2u9esVCxudQdCERE
         Fmn9lT/TPOnvQUlMJ8Qi8f+PMtsF/B3uBfhTkC+RlgtxFetsfpjZRt2dd11WVItwUnRd
         JMKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796014652; x=1796619452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
        b=gHozJM9XvTF4W+B5uFhT2KvXfTRK7oFClIH8ubUSypsYXM6l7EErd2pIo5boNGNX3N
         mthHOWXYybyJyhn7PoVFhw2uv69YOtesC219I1ZdGyajUNjXjlDABInxoneXncFIy09e
         +9jzyoYK9Bw1XNVFItmq0mY3xJT6+ewYPjdVe7kJSnL0BckRYTp09Am44YhhlRcL1U4g
         +iJMb82rCK0kYjHj9rNPdare8E3vcBHI0115PSYd9DZBODPtXRK5d1I1LOkuhrLGIrKK
         Tm17oq7mRnu8ehJUNIpaHVzEM6lwaJO7ZzPl13sKi4iFmLHbwsh3dNBqurfHX02EU6ru
         jnlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014652; x=1796619452;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
        b=Ef989e/3th3sZuqX1ExNho818Z58BMqudoVqGozFasnUYOwfjCRr7uSwR9w+to4e17
         pBBk5Z4AidYdZ2oJ0yVmglVB3R0BHfVXMKPi6CjpgNqC1KfvbxBbg6BYcCSerCBwODGn
         i0rLMfzuj51dgVnWDssYXRC60b0917THnniRb2A+fv2Xp/F+FrM1cxmiS7YqsZe6XHki
         f/SIbziQvGdlkcfNe1JZ8ffIAdxx3hypMfqz9VqXofrjMAuObVEGd3iP0tU3fGjQr0SX
         0OeUEWhQgIP96pEqi5uKW36OjaeHzP5vOxe76AFreET5xvLiDT9l8riGqZrORvCzcZ2B
         YWTA==
X-Forwarded-Encrypted: i=1; AL+hErEzVG5Sj0Znr2IATM/Kl+af553dxu+TJHI9BZHO1dXv8q4MNGXloPbA6k9NiLt0z4eJoJrrZQ9R@vger.kernel.org
X-Gm-Message-State: APuU4Z+zSKUaB2FkZ0FwCwkcKVeqCciCLiGHn3JgpkULuofqFMXiAkUt
	tjdX3f8FnNEPLAt3kdFWTPUGp/eyI+ld+P1FpGKUaa6oj76M0ZJPGiZGAs+kkauq7yx/9GWC1wn
	Xgb5psjifKkdgJ2FiU2M00EWXfRTupJFLyVYZCJLlGQ==
X-Gm-Gg: AZFdTZegp4CtakxErFaMOA5KtfmuomF9v2MZwFgkt/hmN5n1ywr5jACCyiDTId//HRX
	MHvJ6Hyb+XKlMAOhosljmUNchQ9084Ozen380hXSkdGAMQ0POiRiZscx9m9UJJkOdvYMEWbIkU6
	pP1ptv5u26NF1eTtnSLKSkH08kZe37OQTIidcNIu8/xuwjGEnXECO9SOilDPWR9QL5AVHRchyib
	6vwf7nf3rk0hnAG5vWtSZC5iyKLwQFfVaMkTUHdhTDTm7o8ZWCiHdBcN1K2+ZRnxZze7KsT52m7
	obUWhiFVHUZShlhkpXfTf3lPxrLVL7kTnS36XOqbgNKFfm5BrM0pg5TdCRpppCbZehKtvls8/YJ
	3jg9ZjlEKc0fP5WlSYHY9rv6YCZRDuFeykoqsRt/JaKi3FL4BeNJsYzsFJgaf9mHA4z00SG9fQs
	LxJiZZggTdMR4Ls/p674wAf6TN5cNh2/eMDWU4lNjZWwqCvGlzlPWV3yAC
X-Received: by 2002:a05:6000:2383:b0:492:aff5:da4d with SMTP id
 ffacd0b85a97d-4aa545e244fmr86326747f8f.7.1796014652567; Sun, 29 Nov 2026
 20:57:32 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126013724.2533363-1-tanchi25@mails.ucas.ac.cn>
In-Reply-To: <20261126013724.2533363-1-tanchi25@mails.ucas.ac.cn>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 30 Nov 2026 10:27:21 +0530
X-Gm-Features: Aa3M54oIrBjCoEOJ-cFo7n5d8rciUVe-wcl8LjcBX5Byr3CKBw90d_8bUGeIIyo
Message-ID: <CAAhSdy2L+ZSV8n77J7-XNbKSFbqbqbuh8f-cT=DWEe-K6P-21g@mail.gmail.com>
Subject: Re: [PATCH v2] RISC-V: KVM: Account G-stage page table memory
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

On Thu, Nov 26, 2026 at 7:07=E2=80=AFAM Tan Chi <tanchi25@mails.ucas.ac.cn>=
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

Please rebase this on latest riscv_kvm_queue and send v3

Regards,
Anup

> ---
> Changes in v2:
> - Use the allocation order to calculate the number of root page
>   table pages, fixing a Clang warning reported by the kernel test
>   robot.
>   https://lore.kernel.org/oe-kbuild-all/20261126015340.s7bzBtEB-lkp@intel=
.com/
>
>  Documentation/admin-guide/cgroup-v2.rst |  4 ++--
>  Documentation/filesystems/proc.rst      |  2 +-
>  arch/riscv/kvm/gstage.c                 |  6 +++++-
>  arch/riscv/kvm/mmu.c                    | 12 ++++++++----
>  4 files changed, 16 insertions(+), 8 deletions(-)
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
> index 0aace3215d3e..f8841136d852 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -162,6 +162,7 @@ int kvm_riscv_gstage_set_pte(struct kvm_gstage *gstag=
e,
>                                 return -ENOMEM;
>                         set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
>                                               __pgprot(_PAGE_TABLE)));
> +                       kvm_account_pgtable_pages(next_ptep, 1);
>                 } else {
>                         if (gstage_pte_leaf(ptep))
>                                 return -EEXIST;
> @@ -357,6 +358,7 @@ bool kvm_riscv_gstage_split_huge(struct kvm_gstage *g=
stage,
>
>                 set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
>                                 __pgprot(_PAGE_TABLE)));
> +               kvm_account_pgtable_pages(next_ptep, 1);
>
>                 if (flush)
>                         gstage_tlb_flush(gstage, current_level, addr);
> @@ -399,8 +401,10 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gsta=
ge, gpa_t addr,
>                 for (i =3D 0; i < PTRS_PER_PTE; i++)
>                         flush |=3D kvm_riscv_gstage_op_pte(gstage, addr +=
 i * next_page_size,
>                                                          &next_ptep[i], n=
ext_ptep_level, op);
> -               if (op =3D=3D GSTAGE_OP_CLEAR)
> +               if (op =3D=3D GSTAGE_OP_CLEAR) {
> +                       kvm_account_pgtable_pages(next_ptep, -1);
>                         put_page(virt_to_page(next_ptep));
> +               }
>         } else {
>                 old_pte =3D *ptep;
>                 if (op =3D=3D GSTAGE_OP_CLEAR)
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index 6861c0e2728d..ab8d8c94a866 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -805,17 +805,18 @@ long kvm_arch_vcpu_pre_fault_memory(struct kvm_vcpu=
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
> @@ -828,6 +829,7 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>         struct kvm_gstage gstage;
>         void *pgd =3D NULL;
>         bool flush =3D false;
> +       int order =3D get_order(kvm_riscv_gstage_pgd_size);
>
>         write_lock(&kvm->mmu_lock);
>         if (kvm->arch.pgd) {
> @@ -843,8 +845,10 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>         if (flush)
>                 kvm_flush_remote_tlbs(kvm);
>
> -       if (pgd)
> -               free_pages((unsigned long)pgd, get_order(kvm_riscv_gstage=
_pgd_size));
> +       if (pgd) {
> +               kvm_account_pgtable_pages(pgd, -(1 << order));
> +               free_pages((unsigned long)pgd, order);
> +       }
>  }
>
>  void kvm_riscv_mmu_update_hgatp(struct kvm_vcpu *vcpu)
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> --
> 2.53.0
>
