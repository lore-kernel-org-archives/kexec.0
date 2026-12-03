Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4C6606A32F
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 12:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VdkmIj0O;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K2EE+j0T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0YwPXhQ6l6BwEqkzWdquFi+/Ji4Kwt3kEMTWXW2h5DI=; b=VdkmIj0O7kDoH+
	vALpXYVLsPALna6Wrsi5paw0YGSq6uDlY3EbRTMCti6weHPjw2Jl0vQIQsBH1J5ji/f7SwQwogOUl
	LoZmrh1CYA9dFCKSoFYuO0Bko/0ou8GvLVTXNmGJmC/iy25/IMjdb8z/XcANZvb+x6qev+nLOytYb
	GpqqY4tHYQHrZmSexmQhIpVEu8EqNY/hWlIYYFLGdKl2KGxkwZTymeE672zBTELrStSh6coonx6B5
	f7RXWtjoWEpUZTFck91Gfwp7vzlumzY8NzJ6sETDh7/H3LOl33EWgwtTHythE6dNJAs250fDQmaV1
	IcwW2MZddQdLpbRrHUMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6L1-0000000Edtk-0Uyn;
	Thu, 03 Dec 2026 12:55:03 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6Kx-0000000EdsW-3bzW
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 12:55:01 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-498f5fa5103so8604597f8f.2
        for <kexec@lists.infradead.org>; Thu, 03 Dec 2026 04:54:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796302497; cv=none;
        d=google.com; s=arc-20260327;
        b=od0Qfm/iB/NJJHZQGAktVSA4J6NlD+51gVZ6jE3jihwumvvXlGB+20+kC19qS1nSgl
         aZI7zcVd+BTVUs0ue3UnMo8AX4F23O6Sr2CbWR2am7qfULzBGxf/8JKJBSizICh+wJTm
         by4uYMvQQvjQQgD0xxvAOnHj+1EKiTKrjaCRiuFC+ljFSQh9Cv1lrNXE4IHNUMW8YGnf
         QQOjluk4Uymub8jSIbp5BJ1khj5J9KYvoH0dv2rqSY0jpm1C8HY/309XbEZO+rB5IqRo
         pzrfu80Ki8+in9bGyxGXgWKqVtWm6La4bEDXmNkxNlV3R+ZAutNVuGE813HDvn5G/qPV
         tsSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0YwPXhQ6l6BwEqkzWdquFi+/Ji4Kwt3kEMTWXW2h5DI=;
        fh=TLZnuTg+9+Cj1V6tuhNYsWTUxuB303ptYSg1x3Ms5/4=;
        b=q3e28TSz/HPoE+CNmdNvCM6ekbxu6z7nVxuWrhLsl1WxhZBtWPWBQA9RFwzpfUIICn
         hpauaYl2CW8hn/0QVqXC5KWwF/Hg8AvikffmPD/mzpTleWetujv787EpEVuBaY9xINbQ
         YBSCd5fQVBe/Zv45YLqyQtRBler1IxxY1irXI+BXWefejWNc0ix/uYjW5Y6U2wc/Ws5M
         TCQMzE+wkAuMfxjKRiZfMMZI08JFJvYFyNqJ66zQrV1O/xysEJxyeEJm6tgoCxSx756G
         bWP3yyA7bGM9vskUwl6EsPfdzZ4pzvOwofPuFAORqEDKljrDIxmjs6Up79Z0ZbHVDebg
         CueA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302497; x=1796907297; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0YwPXhQ6l6BwEqkzWdquFi+/Ji4Kwt3kEMTWXW2h5DI=;
        b=K2EE+j0TiPxsRAk+ojp7GoZLDk3AF8wcczb+r5i4GUx7e/jDczbHRcvVsiG2zOVWX+
         kEo7l1H3WKReI2sZhZqYrIDl32Yx0V7uel/Xs2ue0fvVytEUmnc6CKZu3ci1/1spppiu
         l39mABozH9+dufs4X4cZBMoBCki0Uf+1ts7WHRvuaLnY9fimW3Gl2e+MYPOT4hc8+xcO
         k+ItyotoK/GtxHdYTjCOPf+VxNuRR6y0kOyFQ2d5h9G7dotrjXgaGvBGQBYZnq89D3MB
         ANyVOHJzPSt4ciPx3feTi8AXJ58gbhBSdBJzqFOB6sVv19BhaNnE8Z3jVqUWFMmd/FAg
         xktA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302497; x=1796907297;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0YwPXhQ6l6BwEqkzWdquFi+/Ji4Kwt3kEMTWXW2h5DI=;
        b=HJkT6qc+TndtxMtuMMl2oy6LHBhLETpESGNsQc8DwX/dak2U3Gigok8A0j6mx431Vs
         QmwH7P14pCcsZ+rWlemmkp8a0wQjVBIiVXU2Ji0WO9A+rx+i/G4KWSxcdrkf/ZxGOeOT
         yp//iYTqhCtyeJYxe4UEeaLx0YneFgVIPhgNj2Mw/HpKYqrQEBSoFfqVWVn/yiiIM9D6
         DrS/08HwOxYqrJJzNk12zg8ZszhDl1Ko+pU1hJrZ0iNOHBEcnftrCq1GX/pZwcO3Gmd8
         nLHyvdBgRMV1Ybam/82JHAy84ihll/bD4oqGuC49IcMglBHLJhnp1goWbl5DCnp19n3y
         VYcw==
X-Forwarded-Encrypted: i=1; AL+hErE0r7UNYHJepXCfFV6hat3RuV8D7OIJND2Nd7G+07PhdEdZX951HoGIx2zx7mWeB+xjvqw3Lg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/8sxykzStr4Bx6PRQqCMPi7/k8V+8J8RmcBFDgs8B4UadnOmVn
	dkcqafHWxm9v+821FqtJGC25b4Uate+2X64ps27to1qemAyxmVBojzIC5AtX0EvACoxlSYq9Ija
	yBneoFsf02rfKci+oyL1P3UVgLNthvEk=
X-Gm-Gg: AZFdTZfVXOS0FxsD6lexaFfBftwwc0tq6sEen0L1zAc6BycQJE4rGc0ajiKmZEnt275
	xWnvhlkdeo24M8htiq6pbsjYbPgcXS1UiNZGa73qVx+d7TRLacmzUpO0MgtYdtz54IHyzK5zpLi
	a2KkxVtfxjTQMnawgPwoBw4+831SMgyb/gHO9T+1eOICXYPmDaNWmOrfu5zHKfsjlPlDO0/h37E
	9zunjAlMJIsluFKbBWzIgzl/d/5X2fkVYUztDR/74zkHBy+hENbDce+gwnsZ0VnuDGU4muebCpX
	j1OWwl3UpiIrsIPmOc0ERo04XRZSz2VLVh/w9sTeAtB5Hx/h62eYSUsP31ZSiqJu5EFcNtvrKzr
	FMpTQUHUBnEptzYOBidYhZBjZnmYSn6JycVm5Ew==
X-Received: by 2002:a05:6000:2dc6:b0:4b4:55f3:a7d2 with SMTP id
 ffacd0b85a97d-4b455f3ae70mr82871478f8f.54.1796302497373; Thu, 03 Dec 2026
 04:54:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
 <20261202091212.363755-3-jiangwenxiaomi@gmail.com> <sashiko-outbox-247456@kernel.org>
In-Reply-To: <sashiko-outbox-247456@kernel.org>
From: Wen Jiang <jiangwenxiaomi@gmail.com>
Date: Thu, 3 Dec 2026 20:54:45 +0800
X-Gm-Features: Aa3M54rakUljxorJ6yQT1Oyx-igYylgZ1oIsYR6rOOL65jA_9_u-eSpiBN-1Ytk
Message-ID: <CAHKocdHKmBkypsMW-D72YhZ7pdQTb6ZS8s0UbxicPUwarb7qXg@mail.gmail.com>
Subject: Re: [RFC PATCH 2/4] mm/vmalloc: add VM_HAS_HUGE_VMAP
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org, 
	Barry Song <baohua@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, David Hildenbrand <david@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Leo Yan <leo.yan@arm.com>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, kexec@lists.infradead.org, 
	Wen Jiang <jiangwen6@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_045459_929371_82F8A031 
X-CRM114-Status: GOOD (  20.19  )
X-Spam-Score: -2.1 (--)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 17:26, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] kho: missing VM_HAS_HUGE_VMAP and page_order in
>   kho_restore_vmalloc()
> --
>
> commit d2fc3c17bc7bc213d515a16185a8e014dcf7b7c0
> Author: Wen Jiang <jiangwen6@xiaomi.com>
>
> mm/vmalloc: add VM_HAS_HUGE_VMAP
>
> This commit introduces the VM_HAS_HUGE_VMAP flag to indicate that at leas=
t
> part of a vmalloc area has huge page table mappings, and updates
> is_vm_area_hugepages(), vrealloc(), and KHO to use it.
>
> > diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kex=
ec_handover.c
> > index 42c6609a1766a..c2d5823b498a3 100644
> > --- a/kernel/liveupdate/kexec_handover.c
> > +++ b/kernel/liveupdate/kexec_handover.c
> > @@ -1288,7 +1288,8 @@ void kho_unpreserve_pages(struct page *page, unsi=
gned long nr_pages)
> >  EXPORT_SYMBOL_GPL(kho_unpreserve_pages);
> >
> >  /* vmalloc flags KHO supports */
> > -#define KHO_VMALLOC_SUPPORTED_FLAGS  (VM_ALLOC | VM_ALLOW_HUGE_VMAP)
> > +#define KHO_VMALLOC_SUPPORTED_FLAGS  (VM_ALLOC | VM_ALLOW_HUGE_VMAP | =
\
> > +                                      VM_HAS_HUGE_VMAP)
> >
> >  /* KHO internal flags for vmalloc preservations */
> >  #define KHO_VMALLOC_ALLOC    0x0001
>
> [Severity: Medium]
> Should kho_restore_vmalloc() also set VM_HAS_HUGE_VMAP and area->page_ord=
er
> when restoring an area with order > 0?
>
> kho_restore_vmalloc() maps the restored range with vmap_pages_range(...,
> PAGE_SHIFT + order), creating huge page table entries when order > 0, but
> never sets VM_HAS_HUGE_VMAP in area->flags or restores area->page_order.
> After restore, is_vm_area_hugepages() returns false and shrinking the are=
a
> with vrealloc() attempts to unmap tail base pages inside a huge mapping,
> triggering a warning in the vunmap path and clearing the entire huge entr=
y.
>

Sashiko raised the same point on my local run before I posted, and I
left it alone on purpose.

As the comment says, kho_restore_vmalloc() recreates an area from
memory preserved by kho_preserve_vmalloc(), and maps it with the order
recorded there, which is the page_order of the original area:

  kho_preserve_vmalloc(ptr, preservation)
    preservation->order =3D get_vm_area_page_order(vm)

  kho_restore_vmalloc(preservation)
    shift =3D PAGE_SHIFT + preservation->order
    vmap_pages_range(addr, addr + size, PAGE_KERNEL, pages, shift)

So block mappings only appear if the previous kernel preserved a huge
area. None of the in-tree users does:

  memfd_luo_preserve()
    memfd_luo_preserve_folios()
      vcalloc()
        __vmalloc_array_noprof()
          __vmalloc_noprof()
            __vmalloc_node_noprof()
              __vmalloc_node_range_noprof(..., vm_flags =3D 0, ...)
      kho_preserve_vmalloc(folios_ser, &ser->folios)

  kho_test_preserve_data()
    vmalloc_array()
      __vmalloc_array_noprof()
        ... same path, vm_flags =3D 0
    kho_preserve_vmalloc(folios_info, ...)

Without VM_ALLOW_HUGE_VMAP the area is mapped at PAGE_SHIFT and
page_order stays 0, so preservation->order is 0 and the restored area
is mapped with PTEs only, which is what page_order 0 without
VM_HAS_HUGE_VMAP describes.

> Exposing and calling set_vm_area_page_order(area, order) in
> kho_restore_vmalloc() would restore both fields.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202091212.36=
3755-1-jiangwenxiaomi@gmail.com?part=3D2

