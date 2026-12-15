Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DEB606A32C
	for <kexec@archiver.kernel.org>; Tue, 15 Dec 2026 13:42:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PvsS5pyD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnhtiKSF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5LVGA2RXsy67xCCNkgw7IS8IID1cqZt+Vcoa0wfYd8Y=; b=PvsS5pyDsLh2J8emeff3RRG4bu
	MnAk2Oyx9CePN15+2e18TsNMTk4qvXY7Mp+H8VxzOrlyU2IFfyllMQslSmu/TEmEvKEQD5A6hBEQe
	5ziyVUVaZZDYSv1D9GPk1UJteB2zrcJBgH8rcOwIceqZZnJJyOUoCm7cvx+G0s0dr3t7Em65NTyjH
	UU5CKbzuTzy/dxB3YZS+Nf0Yly8/lxmNYGw/cYZ29mMG/ZItEidUidfe+e3ITM9nENX2QMf1HQc4y
	TGc3KC1tz7PuedogTuOdbO7GaFpJ3nF8boLTip34t93QQPoEJZ9cPFl2Y2Fg8X2B5j8SlHrsO7Pm+
	M52L70Uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSnk-0000000Ah1q-0g2F;
	Tue, 15 Dec 2026 13:42:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSnj-0000000Ah1K-1jce;
	Tue, 15 Dec 2026 13:42:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D969F4344C;
	Tue, 15 Dec 2026 13:42:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE85E1F00936;
	Tue, 15 Dec 2026 13:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342162;
	bh=5LVGA2RXsy67xCCNkgw7IS8IID1cqZt+Vcoa0wfYd8Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GnhtiKSF2rrh5cXaoY2/TujefuWGr31+vAJbFXX4Z9xvQsVVgDITegrYD4O2b5uDa
	 N51WChf4EqkOf92CYsbKtuA4HPM5NMXycEylPoa82+qi/5Urw1BA2b1wJRwhTIzz0h
	 0TvrQtOhNn9GB3METpVOqYwzRWc2cK12Ycu76WqhTUzuPinok+9D2+6PCcNXo9/DPM
	 S184jtN12x+D+OgobOWkRGv3Vst+CSpyb7NmlF15hgCzvZkSh6QbSkhAquBOvUqQiA
	 gLb3zmEUEiiOU+tMf58qF7krlnFKhKJhgQtAiQxk20jvtMlM1OWhRhj75I3j1Snwlp
	 WIGEJ+bqmY/qQ==
Date: Tue, 15 Dec 2026 07:42:36 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: chleroy@kernel.org, catalin.marinas@arm.com, sshegde@linux.ibm.com,
	akpm@linux-foundation.org, shradhagupta@linux.microsoft.com,
	sohammetha01@gmail.com, yeoreum.yun@arm.com, arnd@arndb.de,
	tzimmermann@suse.de, seanjc@google.com, bp@alien8.de,
	piliu@redhat.com, mpilaniy@redhat.com, pjw@kernel.org,
	me@linux.beauty, linuxppc-dev@lists.ozlabs.org, kas@kernel.org,
	linux-kernel@vger.kernel.org, npiggin@gmail.com, tglx@kernel.org,
	dave.hansen@linux.intel.com, gaohan@iscas.ac.cn, alex@ghiti.fr,
	thuth@redhat.com, rppt@kernel.org, kernel@xen0n.name,
	palmer@dabbelt.com, leitao@debian.org, guoren@kernel.org,
	sourabhjain@linux.ibm.com, maddy@linux.ibm.com,
	mclapinski@google.com, will@kernel.org, tangyouling@kylinos.cn,
	graf@amazon.com, devicetree@vger.kernel.org, Yeking@red54.com,
	blum@kernel.org, pasha.tatashin@soleen.com, mhklinux@outlook.com,
	x86@kernel.org, ben@cressey.dev, loongarch@lists.linux.dev,
	ebiggers@kernel.org, baoquan.he@linux.dev, coiby.xu@gmail.com,
	chenhuacai@kernel.org, linux-arm-kernel@lists.infradead.org,
	kexec@lists.infradead.org, bradley.morgan@linux.dev,
	linux-riscv@lists.infradead.org, prudo@redhat.com,
	mpe@ellerman.id.au, rick.p.edgecombe@intel.com,
	ritesh.list@gmail.com, hpa@zytor.com, vishal.l.verma@intel.com,
	qirui.001@bytedance.com, hbathini@linux.ibm.com, mingo@redhat.com,
	saravanak@kernel.org, mark.rutland@arm.com, aou@eecs.berkeley.edu,
	pratyush@kernel.org, hui.wang@canonical.com,
	ionut.nechita@windriver.com, ardb@kernel.org
Subject: Re: [PATCH v9 02/11] kexec: Add helpers to load the elf core header,
 initrd and FDT
Message-ID: <179734215526.129132.92345955034163302.robh@kernel.org>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-3-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127100925.3019877-3-ruanjinjie@huawei.com>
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 27 Nov 2026 18:09:16 +0800, Jinjie Ruan wrote:
> arm64, LoongArch and RISC-V load the kdump kernel's elf core header and
> initrd by hand, and arm64 and RISC-V also build the device tree for the
> kexec kernel and place it as a segment.  Add helpers for them so that
> every architecture keeps its own placement policy, which the caller
> puts into the kexec_buf:
> 
> - kexec_prepare_elf_core_header() builds the header once per image and
>   returns the number of memory ranges, which x86 needs to size its
>   crash hotplug reservation.
> 
> - kexec_add_elf_core_header() places the prepared header as a segment.
>   The caller provides the kexec_buf with its placement policy and the
>   size to reserve: x86 and powerpc put their crash hotplug reservation
>   there, the other architectures the header size.
> 
> - kexec_add_initrd() places the initrd from the image.
> 
> - of_kexec_add_fdt() builds the device tree for the kexec kernel, packs
>   it and places it.
> 
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Baoquan He <baoquan.he@linux.dev>
> Cc: Mike Rapoport <rppt@kernel.org>
> Suggested-by: Mike Rapoport <rppt@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  drivers/of/kexec.c    | 35 +++++++++++++++++++++++++
>  include/linux/kexec.h |  6 +++++
>  include/linux/of.h    |  4 +++
>  kernel/kexec_file.c   | 60 +++++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 105 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


