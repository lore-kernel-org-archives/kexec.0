Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820F5606AF28
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 09:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ltIhFMma;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CGyFIFXB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ExgWu8L5sTtfv9OtPYmiY5tkBTJ/F9Cyp46i5jNuyoQ=; b=ltIhFMmatfvDgdrEdU+Mpx89Bz
	/0DxiKWILBdH9f/mXyp8J5q3KEjzfUPgZj09FZ2RYuehdX47E3Eb8nC/mdxkGmn904/mf/1h4Dvmo
	kF4RflDh2KD/Yrh9LTHYf7za0hHHZK+R/xu0eWQEbiPk74rFdrAZFp67dhbu5+/GJSgk+qJW4oKwI
	oDEG6xDktV/JODK9u92u/8+K2yz8Uy8ZS+xTSLBQGD7u35vojrwUI3NVeJZZskgM6vIXf2ozyipwO
	Om+zkG7ENnppuKHjCfLt8TRoQ9Paf/dBI0oFO+xfBNv3W/CmIoU6yimmKoSR1WnofeQ2wbu2Xt1L9
	+NaBZoNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd23S-00000006q2Q-3IE2;
	Mon, 14 Dec 2026 09:09:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22w-00000006p5R-35e0;
	Mon, 14 Dec 2026 09:08:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D63F94195D;
	Mon, 14 Dec 2026 09:08:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80C741F01563;
	Mon, 14 Dec 2026 09:08:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239317;
	bh=ExgWu8L5sTtfv9OtPYmiY5tkBTJ/F9Cyp46i5jNuyoQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CGyFIFXBSJ4memNEf5DzV64lE4SoEfwqPqvCE2y/pxbDJm/mj1go+L7pRRWflj3IA
	 34UbiYDjLcsYyuiJ7xGxWs0ENUknD/ex8mbZj+NcfT+HzMq5W001QbH9j6eRhOnNgt
	 TVUFOZAO7eXYJ6hfhc9k8D943MaI3MWVtXYn5E4XUWsl0aNG5ZU0QtbmXiWfgBlGD3
	 PYVLtzXyyXN2togQYnlCQj6JRQmsSxA9NB00LfZMESGZsNXGPN0TxGiR2BrAIFRxss
	 Dv9meNMmpsPY7B8uXmwuyABMYWj4jNzzVYxLFpRZ23NyWiEhus8pyboTCfZ2uiBy/s
	 Y9hZjzERV7OWw==
Date: Mon, 14 Dec 2026 11:08:30 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org
Subject: Re: [PATCH 1/3] arm64: kexec_file: add EFI zboot image loader
Message-ID: <ax-yDleLBTnNRTEJ@kernel.org>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-1-a2965470b6f1@redhat.com>
 <axrcNEq3lshrMbOR@kernel.org>
 <21d3e5f8-55c3-4c81-9df5-acfb5d21b239@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <21d3e5f8-55c3-4c81-9df5-acfb5d21b239@redhat.com>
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 01:00:06PM +0530, Mukesh Pilaniya wrote:
> Hi Mike,
> Thanks for reviewing, please check inline comments.
> 
> On 10/12/26 10:37 pm, Mike Rapoport wrote:
> > Hu Mukesh,
> > 
> >> diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
> >> index b7e29e4d4ad0..5b08d6785ec4 100644
> >> --- a/kernel/Kconfig.kexec
> >> +++ b/kernel/Kconfig.kexec
> >> @@ -111,6 +111,21 @@ config KEXEC_IMAGE_VERIFY_SIG
> >>  config ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG
> >>  	bool
> >>  
> >> +config KEXEC_ZBOOT
> >> +	bool "Enable loading EFI zboot images with kexec_file_load() (ARM)"
> > 
> > Does it have to be user visible option at all?
> > 
> > And if yes, can you move it so it won't be between two bzimage
> > configurations.
> 
> 
> Placement fixed in v2 — KEXEC_ZBOOT is now after the
> KEXEC_BZIMAGE_VERIFY_SIG
> pair (kernel/Kconfig.kexec:123), no longer between
> ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG and KEXEC_BZIMAGE_VERIFY_SIG.

Thanks!
 
> On visibility: I kept it as a prompted bool default y to match
> KEXEC_IMAGE_VERIFY_SIG/KEXEC_BZIMAGE_VERIFY_SIG and to allow opt-out
> of the decompressor selects. If you prefer it hidden, I can make it a
> hidden bool with default y and have arch select it — please let me know
> your preference and I'll respin.

I don't mind it visible, the question was rather why user would want to
enable/disable this option and how much expertise they'd need to decide?
 
> Link to v2:
> https://patch.msgid.link/20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com

Heh, this loops back here :)

But I see it in my inbox, just haven't got to it yet.

-- 
Sincerely yours,
Mike.

