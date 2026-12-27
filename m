Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BF8606A31A
	for <kexec@archiver.kernel.org>; Sun, 27 Dec 2026 12:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sBHPtQiS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hj+eXfpt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KNTijs6TO8/k7/HQ2cyGK8FEYq5eUDDe27PLaYLhODQ=; b=sBHPtQiSJlpoQ0xUfyupzlgYNO
	4+CN8gDZYQ26g015IEIS960KXuHC/SgGtt3HDs3mcOQY+TImppltw2xMA/CSq5bf5NMMrAlVOma6M
	0bZbv2LDU6Eb7rT8hUDATxnsds2lc/KjMVF2xtbpM7NVPN58OumJlFGhGtPc4I1jkyAkS7MbuvvMc
	G/QvJksrfVXkn0VkYYzY42rtYQ7KoinR/nVOqrRsAldKaTVKCCgFdE/BWe6tmNtcB5sAZTl2RTXWh
	bGvxCvmB6pjHD1JEVaHZX7tPy/ziS7P58JJITwo8WdgcW+cimYMuBma5wbLGZ+4m722w3FsP65ks9
	QApEGvFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhnTP-00000000f2Y-1p9r;
	Sun, 27 Dec 2026 12:35:39 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhnTK-00000000f2E-1d7E
	for kexec@lists.infradead.org;
	Sun, 27 Dec 2026 12:35:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8899A605D6;
	Sun, 27 Dec 2026 12:35:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 444331F000DA;
	Sun, 27 Dec 2026 12:35:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798374932;
	bh=KNTijs6TO8/k7/HQ2cyGK8FEYq5eUDDe27PLaYLhODQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hj+eXfptT2gx5TkO7Ocrbpccc4TomO1ExFKbVCMCp9qHOOvO0m+9Rcy3rip3Iz3/r
	 IDEIz5zlGnm4JbPcGxNcNwrZA3HU4rsgyVA5Lczj6gCTr3aybfQcRVMqtHOXZeLYGE
	 AxLWWQNsRMcrYGejf5l9Ug1adb9TrN3kQKEvqosxnh/LT2vjqm/wU0r+u5usyaP/XX
	 k4MW0k+YZ4+ZLzrANATOukeLQDrziX5rMv65irYG1kZE02cFecCjP3N1JV6/P9M/ZS
	 pQc/MfnP+Q/QhPpM+x8hRE+Hpgz9yLODBG8WiuKdfFdzOOG/1Rq/WiOjnFd82/dklg
	 WBRMrry5/hUrw==
Date: Sun, 27 Dec 2026 14:35:27 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Aryan Sinha <sinha.aryan03@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kexec: Return -EFAULT when compat kexec_load() fails to
 copy segments
Message-ID: <azEGD3gaAeQ3CS_K@kernel.org>
References: <20261224151636.33871-1-sinha.aryan03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224151636.33871-1-sinha.aryan03@gmail.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 08:45:42PM +0530, Aryan Sinha wrote:
> copy_from_user() function returns the number of bytes it cannot copy.
>  The compat syscall passes that value back to the userspace, so a bad segments
> pointer gives a positive return value and it looks like success.
> 
> To fix this, we return -EFAULT like the code did before it was reworked, and like the
> native syscall does.
> 
> Fixes: 5d700a0fd71d ("kexec: avoid compat_alloc_user_space")
> Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
> ---
>  kernel/kexec.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)

I queued this and the patch will appear in liveupdate tree after the merge
window.

-- 
Sincerely yours,
Mike.

