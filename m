Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD40606A31A
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 10:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LVoqvH7R;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPgNqtDY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3KYrgbCX0eX/sE44dxGOP/jxfcTuW4e4Af53IF6FgP0=; b=LVoqvH7RPTKwS2
	DWTNCBEoztQ9RAl7fyJ2rKxdaK+XRU/qV8QUFdKkGnkSxUHu0oycsGLSktZZosIf32Gv1cO1BV5rn
	adUhu+0XXcb/hroEA4oXfzJMgsZxSFRswxov8b8o3K7/L6rp11IqE2zJPTXdzSc6/bb+l8ASol3Mr
	zaobeD2xd2Y/tadMmGOQi9S9xmQY4tUo4zQFj2F3jRijrvqHP+IsnnSwW5sM5Bo/VbAVd1W6IfLf4
	C/7mwEdjvVFtxOIpbrg1jUiSD2MeUp2K3q+d5sw4+zOBFqZh9uDUVrdN2bkLfTxRm9CyTzLHPupX4
	vqGqU/EtxYE7pd/I/BQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyEE-00000000USi-3yKM;
	Fri, 11 Dec 2026 10:51:54 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyED-00000000USO-3EDm
	for kexec@lists.infradead.org;
	Fri, 11 Dec 2026 10:51:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 08BD060211;
	Fri, 11 Dec 2026 10:51:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AD021F0093B;
	Fri, 11 Dec 2026 10:51:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986312;
	bh=3KYrgbCX0eX/sE44dxGOP/jxfcTuW4e4Af53IF6FgP0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FPgNqtDY2FJZ2BfLN31uR5xSxf3zj8mU0PT5uBP6SXY/RY8+aGEqTyM9zluQvdRek
	 GSBuLUdxxCb4dJXyvWjG60WdOhvXdEktW+f9Sr54DiCAwGKFvKnkqR37I6kPBRhI3k
	 rtJydBzZBn5CXOwJU3r5/3yWVVydv0pSYrIrps9Gq/tuJ2A4+HYunaOV1LP9G+gx2c
	 OV7CSg6k9tq2/TOUYi2pOBKQO0TKO/2jbsZ3cYLCFimskL1hkzwW/SiOzOlcUEhsxt
	 NmbjUz/QobnNzVrUfBUxqbpS7M/kQA17HDdmqWp9DbcZ/bCwohIkbVxdGk8+hTQ1NR
	 qfN/Abk5gRlyg==
Message-ID: <sashiko-outbox-263162@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fs/proc/vmcore: refresh elfcorebuf pointers after
 realloc
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>, akpm@linux-foundation.org, bhe@redhat.com
Cc: guozh23@xiaopeng.com, kexec@lists.infradead.org, "Liu Chao" <liuc63@xiaopeng.com>
In-Reply-To: <20261211101649.1859747-1-zhugl3@xiaopeng.com>
References: <20261211101649.1859747-1-zhugl3@xiaopeng.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 10:51:52 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101649.1859=
747-1-zhugl3@xiaopeng.com?part=3D1

