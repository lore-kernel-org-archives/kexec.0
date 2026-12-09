Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3588606A32D
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 16:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zPFqpeuS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVZGAryj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NczjcmxFnJriCgIfm0S/Ar75lDVNPLB/diWvmPzk3mM=; b=zPFqpeuSFT2KVe
	u6ZBjbOS37hRBfh7lRh57FKSUyIqzv/7aElBd39RZH2ZVx+ect3H2PMTJ2A3/UAMVWUXT69ln46Wn
	sbCam3pupMBaDy5EFhS0wYSOxudwjftsVafBLNoVk0NGsB3K67nuG8dVLyuJECOcoPgpfL9l6qtJ/
	pXU0/KT8TY/UCt7F2q7+Fp9qrz48bvrVOxjs7pdecGVRoTSHqnz1ZB2pYCHj2p7QIPqno9j6d2RPC
	0vNQ3UuXCptNZWhxuF/feO1ZN0G79TXICQhuCtFeBMKvnCWDUe+jUzKV/9KF9P/sjqu+44PCwbI42
	KA35fZAxOQpwb72AQtZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKDZ-0000000CaHG-2YRl;
	Wed, 09 Dec 2026 16:08:33 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKDX-0000000CaH7-35z5
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 16:08:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F21EA61FAD;
	Wed,  9 Dec 2026 16:08:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 316791F00936;
	Wed,  9 Dec 2026 16:08:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832510;
	bh=NczjcmxFnJriCgIfm0S/Ar75lDVNPLB/diWvmPzk3mM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KVZGAryjlQChb8ZGFk8T6VVJ7Gj2IfmHUM2W8BIHOVZqhTT+jTA8vkB6eXngNIL38
	 X4d4AB8cCLMEu1jAqqlLZc01Md0GdroU0u8Mwr59isWOTOwasnXtQ98XK0yWrC5sdy
	 o+vkgu+EAIJHJbP5+EUC8LLJq9mzAPioRSOKwyrQFEa9nfAtEkX+aWKsUETvcQGo8e
	 lrEBFAQo8JX2EPJ7XrPru51Q1iIdt75go3GVpyiktszAxQyzvx6MFFEJ6q0rTP7TqK
	 jzNQdyDg5o4lfph7QzSjZ5gOxzZu1zW5WRMgU6oJueA4bxzPKC4F4pg8U0GVyuRGUb
	 /yRTXrxx8qQdw==
Message-ID: <sashiko-outbox-259145@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] arm64: kexec_file: register the EFI zboot loader
To: "Mukesh Pilaniya" <mpilaniy@redhat.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <tatashin@kernel.org>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Nick Terrell" <terrelln@fb.com>, "David
 Sterba" <dsterba@suse.com>
Cc: kexec@lists.infradead.org
In-Reply-To: <20261209-zboot-loader-v1-2-a2965470b6f1@redhat.com>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-2-a2965470b6f1@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:08:29 +0000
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: kexec_file: missing cond_resched() in zboot_gunzip()
  inflate/CRC
--

commit 08c5f5e68a40fa84bdebf9eb75816fad71381329
Author: Mukesh Pilaniya <mpilaniy@redhat.com>

arm64: kexec_file: register the EFI zboot loader

This commit registers kexec_zboot_ops in arm64's kexec_file_loaders[] ahead
of kexec_image_ops so kexec_file_load() can load and verify signed EFI zboot
images.

> diff --git a/arch/arm64/kernel/machine_kexec_file.c b/arch/arm64/kernel/m=
achine_kexec_file.c
> index 14f453dd09465..58a8a6e67dca8 100644
> --- a/arch/arm64/kernel/machine_kexec_file.c
> +++ b/arch/arm64/kernel/machine_kexec_file.c
> @@ -23,6 +23,9 @@
>  #include <linux/vmalloc.h>
> =20
>  const struct kexec_file_ops * const kexec_file_loaders[] =3D {
> +#ifdef CONFIG_KEXEC_ZBOOT
> +	&kexec_zboot_ops,
> +#endif
>  	&kexec_image_ops,
>  	NULL
>  };

[Severity: Medium]
Can registering kexec_zboot_ops stall the CPU while zboot_gunzip()
decompresses and verifies large images?

zboot_load() accepts uncompressed images up to ZBOOT_MAX_IMAGE_SIZE (1 GiB),
and zboot_gunzip() inflates the entire payload and computes its CRC32 in two
monolithic calls with no cond_resched():

arch/arm64/kernel/kexec_zboot.c:zboot_gunzip() {
    ...
	rc =3D zlib_inflate(&strm, Z_FINISH);
	zlib_inflateEnd(&strm);
	vfree(strm.workspace);

	if (rc !=3D Z_STREAM_END || strm.total_out !=3D out_len)
		return -EIO;

	/* Check the payload against the gzip trailer CRC32. */
	crc =3D crc32_le(~0, out, out_len) ^ ~0;
    ...
}

On CONFIG_PREEMPT_NONE or CONFIG_PREEMPT_VOLUNTARY kernels, loading a large
kexec or kdump image can monopolize the CPU long enough to cause scheduling
latency spikes, RCU stalls, or softlockups.  Running crc32_le() in a second
pass also streams the entire decompressed image back from DRAM.

Decompressing in chunks with Z_NO_FLUSH, updating the CRC32 per chunk, and
calling cond_resched() between chunks (matching the per-page cond_resched()
in kexec_core.c) would avoid both the CPU stall and the second DRAM pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-zboot-load=
er-v1-0-a2965470b6f1@redhat.com?part=3D2

