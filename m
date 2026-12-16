Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782AC606A320
	for <kexec@archiver.kernel.org>; Wed, 16 Dec 2026 16:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H1Ore7q3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fo8/MLx7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JKAVwj/MXIww/ogOfFqZETeEZk0fPLsVA4aopw8fwhw=; b=H1Ore7q3sQdJLD0XTAIu/92yev
	CJoD2GUs8pI9/AWCjN0QhmsvDkBvsOjL8S59d1T2r/1zVMGWWUlJurCp4s+VsNgolfmu/qbxF7i7/
	gSM2ACs/ogy/RBHdjtEZgstE5Z1iM5a6TtvMMC5dfIvpmc9nOpjjL3SQ4vuzlpy03SBQjkq18ta6k
	V93RZBKbNINww4C+50ugKLx3FBRQXXrji8JKsMyzev22aOdU0DDX2+9wqym2ah/GUWqX6JRx9T4Mk
	7/VASoykxdSh/Ei0LmBGanwWsm2CKtEOUNtQ5/4LWUR5IiVJxz/Bczdv+q3224nmDP1he+iW7cfmw
	tum9WiGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsGt-0000000EUtt-3Csp;
	Wed, 16 Dec 2026 16:54:31 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsGs-0000000EUtc-0kQW;
	Wed, 16 Dec 2026 16:54:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5F03762DBD;
	Wed, 16 Dec 2026 16:54:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EBBD1F01562;
	Wed, 16 Dec 2026 16:54:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440069;
	bh=JKAVwj/MXIww/ogOfFqZETeEZk0fPLsVA4aopw8fwhw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fo8/MLx7cn+6mBy55hwWjc+m4se80hAp0Qcv4fnhmiMZNJnCOHYjkTjdCUBZFNLSp
	 WzwbUCzBwpBAwcBZpmcygTSQEd2WtZ7ASAkmF+iUxgAO1rpG3RWbwGC5hSp9APAmqE
	 G13jVZneRhqLLEAgUfjEh9lGirTql2HHkBcOU2Ucq3/e17ekUBHnJisGUlQvCX1s40
	 KK/5xwnXR8l0oK8ZKsj+BJYuwcjUUTqeqi/ZOiHAJwRibuQhqZ1ZuPZxhyCrEdcGSC
	 JbAWaxhVNPiCJpM39kFT1B3w+yYBHSgQsBAyByLw/Qy6cmcywM5cbw/zcXaGZEaLDg
	 VYGPWvGV9IB4w==
Date: Wed, 16 Dec 2026 18:54:17 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>, Yao Zi <me@ziyao.cc>,
	Han Gao <gaohan@iscas.ac.cn>, Han Gao <rabenda.cn@gmail.com>,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev, kexec@lists.infradead.org,
	linux-s390@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Mikhail Zaslonko <zaslonko@linux.ibm.com>
Subject: Re: (subset) [PATCH 0/5] riscv: kexec: fix kexec_file with
 CMA-backed segments
Message-ID: <ayLCObs5hRfsqUXV@kernel.org>
References: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
 <179630992111.2072530.6357324258898333104.b4-ty@b4>
 <20261216163621.768103A4e-agordeev@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216163621.768103A4e-agordeev@linux.ibm.com>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexander,

On Wed, Dec 16, 2026 at 05:36:21PM +0100, Alexander Gordeev wrote:
> On Thu, Dec 03, 2026 at 04:59:53PM +0200, Mike Rapoport wrote:
> > From: Mike Rapoport (Microsoft) <rppt@kernel.org>
> > 
> > On Fri, 23 Oct 2026 15:33:13 +0800, Han Gao wrote:
> > > I ran into these while doing kexec_file reboots in a loop on a Zhihe
> > > A210 board. Things mostly worked, but every few rounds the next kernel
> > > would hang or purgatory would spin, depending on where the segments and
> > > the DTB happened to land. Most of it goes back to segments now being
> > > allocated from CMA, which exposed a few assumptions that no longer hold.
> > > They are separate bugs, so each one gets its own patch.
> > > 
> > > [...]
> > 
> > I'm taking kexec fixes via the kexec tree, they are relevant for !riscv too.
> > 
> > Applied to kexec-7.5 branch of liveupdate/linux.git tree, thanks!
> 
> Hi Mike,
> 
> kexec-7.5 branch is the base for s390 crashkernel CMA support series in
> linux-next: 7f25ee99d571 ("Documentation: kdump: Add s390 to crashkernel CMA")
> 
> So far it looks like the branch is going to make it to 7.4, but in

You mean 7.5? ;)

> case you want to rebase or drop it, could you please let us know?

I don't plan to rebase or drop anything from there.

> Thanks!

-- 
Sincerely yours,
Mike.

