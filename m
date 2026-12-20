Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FBA4606A688
	for <kexec@archiver.kernel.org>; Sun, 20 Dec 2026 10:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U4Yrl6bI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bakEi0Sr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mp6m9LdBQGQqsqwXPKNHZF2Pfw6CxuuXCmdwIHQTIdI=; b=U4Yrl6bIspMDM0+ghRbH0YasZU
	5crGEFgzB9w6cKPKb6AH+zfbIJhyIUmSMeub+UMaZV0YKdvOEfsSmlxcS/7OwZCrEWCpoiReA4Wlw
	qE4ojuEQ9AldQOmofEtQ5rWv5nL/y76wpw2rn5MLt3cdMRgvqnk+TccJIc4u+yi81w/8lXIRdPvcS
	c5yr9Sm2fWaaDyo5swVKEpbXfCxwA2iF8loSEufgMh7MXTOWPuou3vMxdK1Xcmtd1rTGHQBZZdqW5
	jy+E3/rsxFPKZMMckj2fbrSuxgusmqwVVcu9JxY9PPstbm6bpyBx2Lgeq+O3Er86KTZmBGc/enUBb
	ChxD0SUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfE2x-000000062zO-3Dyr;
	Sun, 20 Dec 2026 10:21:43 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfE2w-000000062z3-2rbn;
	Sun, 20 Dec 2026 10:21:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CFB40611AB;
	Sun, 20 Dec 2026 10:21:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6433C1F000D9;
	Sun, 20 Dec 2026 10:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797762101;
	bh=mp6m9LdBQGQqsqwXPKNHZF2Pfw6CxuuXCmdwIHQTIdI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bakEi0SrylymUjDw55gTuGAelePERpmku6CBdADi3jRqINujcw3KnlVSSgNPo95Kb
	 Ih45lHy/4QzgrBf/fuIxSTvYm+6TRc9twviP1wNdOdBg4+pKjbIBtv2TnoYOUWkwdp
	 7yLQDImP9VKsZZYS5cRdPNHO1p61O2gTVjdC464/JXTashT3f8Rww9ykOUAoPhrW2n
	 MB4H9KvkqRPC9P4r26SHj17pr4l/2vZ2WfSiJzpvzt6S20d7bX0MsRvQPUzK8ycbG7
	 DqL7vxl463lde5hOKP6QllaZ7CpRZInfbMV3OycQ+TU3juE1TuHehtMIbu5ubjASbq
	 Ki6pnqyNwLDMg==
Date: Sun, 20 Dec 2026 12:21:33 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Seke Kazuru <kazuruuni@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	Chen Pei <cp0613@linux.alibaba.com>, kexec@lists.infradead.org,
	linux-mm@kvack.org, devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org, regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property
 name
Message-ID: <ayesLWYsZz_OB3H1@kernel.org>
References: <20261216102159.1434-1-kazuruuni@gmail.com>
 <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
 <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sat, Dec 19, 2026 at 12:28:57PM +0200, Seke Kazuru wrote:
> Hi Rob,
> 
> Thanks for the reply.
 
Please don't top-post on the Linux kernel mailing lists.

> No. I do not know of production users, and I missed that part of the
> review. Could you point me to it?

https://lore.kernel.org/kexec/20260811162642.3504565-1-pratyush@kernel.org/ 

> What I would still raise is that the failure is silent. The new kernel
> finds linux,kho-fdt, does not find the range, and returns from
> early_init_dt_check_kho() with no message, so the preserved state is
> gone and nothing in the log says why. When the KHO compatible strings
> differ, KHO does say so ("handover FDT ... is incompatible") and
> disables revival.
> 
> If compatibility is not wanted, would a v2 that keeps the new name and
> only adds a pr_warn() for linux,kho-fdt without linux,kho-bootmem be
> acceptable?

The renaming series should have bumped compatibility string, that's the
only fix required.
 
> Thanks,
> Seke
> 
> On Thu, Dec 17, 2026 at 5:02 PM Rob Herring <robh@kernel.org> wrote:
> >
> > On Wed, Dec 16, 2026 at 4:22 AM Seke Kazuru <kazuruuni@gmail.com> wrote:
> > >
> > > Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") also
> > > renamed the /chosen property that carries the KHO boot memory range,
> > > from "linux,kho-scratch" to "linux,kho-bootmem". The writer
> > > (drivers/of/kexec.c) and the reader (drivers/of/fdt.c) were changed
> > > together, so a kernel only finds the range when the previous kernel
> > > uses the same name.
> > >
> > > The property is part of the handover between two different kernels.
> > > A v7.3 kernel writes "linux,kho-scratch". v7.4-rc7 looks only for
> > > "linux,kho-bootmem", does not find it, and early_init_dt_check_kho()
> > > returns without calling kho_populate(). The new kernel then boots as
> > > if from a cold boot, and the preserved state is lost without a
> > > message. A kexec from v7.4-rc7 back to v7.3 fails in the same way.
> > > The KHO and LUO compatible strings are equal in both kernels, so
> > > nothing refuses the pair. x86 is not affected, since it passes the
> > > range in setup_data.
> > >
> > > The /chosen binding in dt-schema documents "linux,kho-scratch", and
> > > no released kernel writes "linux,kho-bootmem". Restore the old name in
> > > both places, with a comment so that the name is not changed again. The
> > > rest of the rename stays.
> > >
> > > Tested on QEMU arm64 (virt) with the liveupdate selftest
> > > luo_kexec_simple: with this patch the preserved session is retrieved
> > > after a kexec from v7.3.8 into v7.4-rc7 and back; without it, neither
> > > direction retrieves it.
> > >
> > > The fault was found with a cross-version live update test harness
> > > written for an ongoing study. The harness, this patch and its
> > > changelog were prepared with an AI coding assistant (Claude Code,
> > > Anthropic) and reviewed by the submitter.
> >
> > The incompatibility was discussed during review of the rename and it
> > was a conscious decision that compatibility was not needed. Are you
> > saying that was wrong and there's real users in production?
> >
> > Rob

-- 
Sincerely yours,
Mike.

