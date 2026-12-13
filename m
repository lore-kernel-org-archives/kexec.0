Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E1E606A329
	for <kexec@archiver.kernel.org>; Sun, 13 Dec 2026 10:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ceROADIA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bc1JWZ4e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wK3uHDUaqlAhaa5+Hk0K7taAjpi54aJ4wL4sciYpICE=; b=ceROADIAtwhUPZ
	4RK1xXU+8XzvUDY96TCF0SxlsorKyoHRSzae4Q+wOzXHa/Y+i2DlOKxH/r0Eq0mGOsgeX6ESEfMmf
	iSGZyhNxBL4KIoDmhY5o9DX9i5X9QbjEAFb/5vDakAlVEXM4f2wOGamHjHkARy5z9QdpRXRpOiyKR
	C4KEuJBvPS8dLRGeUWWn4KZPzELLMNTe9+uabsLjS28Eq5BLj3dc6Urhh8kIqf37EXX1TwTTS3ALu
	D3jWFaDUl+Z+D90zJnUobAtDjRk6X6xJmnlwUy2YIQ/2E30zp8BWzWRyHX/dIzfUmL9lCGcUX4IEv
	NQl6mALXqrzJPPs12kEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgyu-00000004beI-33P6;
	Sun, 13 Dec 2026 10:39:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgys-00000004bdz-3CQO
	for kexec@lists.infradead.org;
	Sun, 13 Dec 2026 10:39:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7309F43C88;
	Sun, 13 Dec 2026 10:39:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E5F41F01562;
	Sun, 13 Dec 2026 10:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158342;
	bh=wK3uHDUaqlAhaa5+Hk0K7taAjpi54aJ4wL4sciYpICE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bc1JWZ4e9ps5G0B8HthhAZFUEbwhrqNoqfENciGG2MxhtbGH5KpyuExtMWGlIOvnH
	 9BqsRPcWTvmEYsTRKsOzBwk9i1XKcJ99uZp9co66aR8T7MWP5PD7qdfCd+DslU3fTC
	 g25iA4lI/qsOpDDYv914VJB0hultQlpIclK633drYlK0dupveIm8GveDnXxgYKJ3Bz
	 a5f18QeokC86IrKB99BEW+B6NsINzkv94eootzQsbkdgiLOksQu9uOi4dOAs1vbTTc
	 KVkGKFFErZZdPpDOCl4U5Jxz9vE6Lzmbf3jZRYJXsS8BRx0+fr2jf26ERM9/NxjefA
	 uuomvlzX7PmRw==
From: Mike Rapoport <rppt@kernel.org>
To: tatashin@kernel.org,
	pratyush@kernel.org,
	Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>,
	pasha.tatashin@soleen.com,
	graf@amazon.com,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] kho: handle failures to reserve preserved memory
Date: Sun, 13 Dec 2026 12:38:52 +0200
Message-ID: <179715832012.737179.7211179026306709122.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796530230.git.chris@chrisdown.name>
References: <cover.1796530230.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Sat, 05 Dec 2026 20:15:05 -0800, Chris Down wrote:
> When a kernel boots with a handover, kho_preserved_memory_reserve()
> reserves each range of preserved memory in memblock, but it ignores
> failures. If one happens, memory that a KHO user still expects to
> restore can be released to the page allocator. This needs memblock to
> fail to grow its reserved array, so it's unlikely. But if it does
> happen, the result is bad enough to be worth handling.
> 
> [...]

Applied to liveupdate-7.5 branch of liveupdate/linux.git tree, thanks!

[1/3] kho: don't use is_kho_boot() to check for inherited bootmem
      commit: df70b5a6107d6ba18d75051867c97c4e3ddc63e9
[2/3] kho: leave inherited bootmem alone if the handover fails
      commit: 0b38e69111e40e4a5feffaaf3bbd0df9f4f6314b
[3/3] kho: drop the handover if preserved memory can't be reserved
      commit: fa7ec2829a6139c2e1fccca750c3b4ac2c400c28

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: liveupdate-7.5

--
Sincerely yours,
Mike.


