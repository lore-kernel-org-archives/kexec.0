Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B24606A31D
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 08:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bHebxocf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1qAMGLU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0anSqQIH/UnrXKb8vDPkW1sio0cxsaQ+wflN0gpwSZ0=; b=bHebxocf5J7ak5
	oiScLBZczAEIwBwMxazzZCaIWCSh3pVNqclYGKbxkz5HYCs/sCcOeumXbz7E6vnkJutdlelHMX1wp
	CUvAprg+2RbOA6vsQciZ0hdN1cariTvw3XkVU/FHcPVZhP3homp/s3beHAhko1y4NfYQGj827KEjS
	jIoReWG1CCRntyxc//zIf2xmITj2xd/oWACBjF4C30HeSta3E9xtKYxJsIlHcnrzE4Wqqww7WUa9i
	04wFoNLmQdeCpR4FBXBU99ZhyfrAx85y43gCiHqoMQspNNi7WHaYjaLr6B2CYGVrW5yEXKtx/EkQg
	fZkjMgMB8wx6oM/eg0hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Uu-00000006ho9-1nJk;
	Mon, 14 Dec 2026 08:33:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Us-00000006hnO-1ts9
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 08:33:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1FFE742DBF;
	Mon, 14 Dec 2026 08:33:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE8EF1F01563;
	Mon, 14 Dec 2026 08:33:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237206;
	bh=0anSqQIH/UnrXKb8vDPkW1sio0cxsaQ+wflN0gpwSZ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J1qAMGLUcHndybL3Uobtg5+SLGkZhM+PtEL+pJt+NdQcf0Lw0L/QFE/hFw5ocvc5Z
	 uw7u8sEK97GmBiOMFcx2xBeF8OpFk+O5uc0qAf5+f2mpZPIzxZiAIA0SLDq3ubY8nE
	 AY2nFebEMhUXs8V2rU4PiaoA7zSAFHQvzWpi7dTjAwnH3ZsfQg9EwQLvuoP5Rl9J7z
	 O9VGGTOFX7e1oIo61DurOuDRUdA+u/HNc+BHyNIIWZNEnWhmmvAEVRFUiX1wnUsHDW
	 EfYn+P6EsvhXV2Z6Q0c50rDA2ICYYIsOy216IDg8SmEDvRDaTZH7Hl0XFLo8CC5DMX
	 KiDsKAzRbggCA==
Message-ID: <sashiko-outbox-268120@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] fs/proc/vmcore: refresh elfcorebuf pointers after
 realloc
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Baoquan
 He" <baoquan.he@linux.dev>
Cc: "Mike Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, kexec@lists.infradead.org
In-Reply-To: <20261214082236.52823-1-zhugl3@xiaopeng.com>
References: <20261211101649.1859747-1-zhugl3@xiaopeng.com>
 <20261214082236.52823-1-zhugl3@xiaopeng.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:33:25 +0000
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: Liu Chao <liuc63@xiaopeng.com>
>=20
> vmcore_add_device_ram_elf64() caches the ELF header and the first program
> header in local variables before resizing the buffer.
> vmcore_realloc_elfcore_buffer_elf64() may then free the old buffer and
> allocate a new one, which happens whenever the rounded up size crosses a
> page order boundary. Both cached pointers still refer to the freed buffer
> and are dereferenced afterwards: e_phnum is read from the header to locate
> the new entries and the program header pointer is written with the PT_LOAD
> data of every device RAM range, so the new entries end up in freed memory.
>=20
> Recompute both pointers from the current elfcorebuf once the reallocation
> succeeded. The header contents are copied over by the reallocation, so
> e_phnum is still valid, and the new size was calculated while the old
> buffer was still alive.
>=20
> Fixes: 7ad4d1f6e6ef ("fs/proc/vmcore: introduce PROC_VMCORE_DEVICE_RAM to=
 detect device RAM ranges in 2nd kernel")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214082236.5282=
3-1-zhugl3@xiaopeng.com?part=3D1

