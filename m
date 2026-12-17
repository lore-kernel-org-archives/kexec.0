Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FA4606A329
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 15:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zrEgkbbz;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VTewGGWa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nR3jETB78626sDVdBtDLGsbgcIO6nlIdiwmYBCrvGkc=; b=zrEgkbbzKwm1Z3hFaVht6H069b
	6Mn8FEfYfMLiJ4uoPG3Ja+21ttmRjOChNGhe7N3mfz9G5Do7WE80wk8sLSwHKJtwnUqnKYfRzEteJ
	B+AtYkC8Kq7RyYEUhgANB7wZ8vfsmFqwdFvbLuv2GqDYnkU57nSAkh1oXTmr03HX76JFA93kZv3nM
	mM7jd3DOpmYml4wr0QTqt2mibbuv0/ZWA3IA1KNoAxXAjd+JLg+pjGijbA3+ewL0htpgqXE8NhClx
	AkF8XSzlxHXjRbM7wNbbxfTdKR+IFnbIPXn7VQ8Rf3Bx1lGpVURB6S1WpM6OIhwWbJrR3uQ/TAB0v
	7qLYGoqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeD0w-0000000H9sG-2n01;
	Thu, 17 Dec 2026 15:03:26 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeD0q-0000000H9qJ-0fRB
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 15:03:25 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 62E86143D;
	Thu, 17 Dec 2026 07:03:16 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C54DF3F632;
	Thu, 17 Dec 2026 07:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797519799; bh=VyKcN3Pxne+6vSJhF/BTdmsM4dbjycGFIR1ZTMDusHs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=VTewGGWaHS7j4zhKAlLWBdkCChnkMBHxsQA+kMkkj+hDnq2yzDwR56MVodgcEKJof
	 2vIXf1Qydtl1QuQuyxlecdkJKue0s68Z7eamq25WzNBGkhzWcGzBiulK1qHSt4pkl8
	 dxyshKVtyjvb9SfiBHjca3nJWNLPmMzB255Jw8i4=
Date: Thu, 17 Dec 2026 15:03:06 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org,
	kernel@xen0n.name, maddy@linux.ibm.com, mpe@ellerman.id.au,
	npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
	sshegde@linux.ibm.com, pjw@kernel.org, palmer@dabbelt.com,
	aou@eecs.berkeley.edu, alex@ghiti.fr, tglx@kernel.org,
	mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com,
	hpa@zytor.com, robh@kernel.org, saravanak@kernel.org,
	akpm@linux-foundation.org, baoquan.he@linux.dev, rppt@kernel.org,
	pasha.tatashin@soleen.com, pratyush@kernel.org, ben@cressey.dev,
	leitao@debian.org, mpilaniy@redhat.com, yeoreum.yun@arm.com,
	coiby.xu@gmail.com, Yeking@red54.com, prudo@redhat.com,
	bradley.morgan@linux.dev, sourabhjain@linux.ibm.com,
	blum@kernel.org, hbathini@linux.ibm.com, qirui.001@bytedance.com,
	hui.wang@canonical.com, sohammetha01@gmail.com, guoren@kernel.org,
	gaohan@iscas.ac.cn, ionut.nechita@windriver.com,
	vishal.l.verma@intel.com, seanjc@google.com, ardb@kernel.org,
	arnd@arndb.de, tzimmermann@suse.de, kas@kernel.org,
	rick.p.edgecombe@intel.com, mhklinux@outlook.com, piliu@redhat.com,
	shradhagupta@linux.microsoft.com, thuth@redhat.com,
	ebiggers@kernel.org, me@linux.beauty, mclapinski@google.com,
	graf@amazon.com, tangyouling@kylinos.cn, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	kexec@lists.infradead.org
Subject: Re: [PATCH v9 03/11] arm64: kexec_file: Load the other segments with
 common helpers
Message-ID: <ayP5qrWsfi8zhCxs@arm.com>
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-4-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127100925.3019877-4-ruanjinjie@huawei.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_070320_323756_2D717D78 
X-CRM114-Status: UNSURE (   7.85  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 06:09:17PM +0800, Jinjie Ruan wrote:
> Use the common segment helpers to load the elf core header, the initrd
> and the DTB instead of open coding them.  The initrd and the command line
> come from the image.
> 
> Cc: Catalin Marinas <catalin.marinas@arm.com>
> Cc: Will Deacon <will@kernel.org>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Baoquan He <baoquan.he@linux.dev>
> Cc: Mike Rapoport <rppt@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>

IIUC with patch 3 there's no function change for arm64.

Acked-by: Catalin Marinas <catalin.marinas@arm.com>

