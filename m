Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78249606A31D
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 13:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZJQ4iL4T;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MBkeuT7k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7LrgXb7qC9zJEXZ6h6fFP9rkaH9xppMkktyLjYLvRzA=; b=ZJQ4iL4Tdrcmvf
	+7/QyA8oVigiE/sDhNHDmBQ2HcDrAVh6iqD+OuLpmt31PyNZqPt3uDhLtmF7ZzSXvejSKZ/m+FXQ+
	cZfYnnP4Tls0E3vhI4ugpUdWRbQUZtPAA6ln3QFz5OH1freHaSS5eiVW9Ukqhmnk6gY3AIbkgLgp3
	WWRUsvSQS/WdSjykuEtt+eVKzi9WOEV8btK8UoKc9MEj5wkgOluLi4NZz3QtsCCYEdqgygH6eYaaj
	Joz+CpFZ8+1L7QaybRhCEPJWJ/AvdKOSxSvwzEfl5uVjNT/nI4FRnMeMwBRETgJk+9Z9/S0lQxYCR
	MJPM0a9pK2ELv3qx5jSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBCo-0000000GqCW-0vTF;
	Thu, 17 Dec 2026 13:07:34 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBCn-0000000GqCH-0o2l
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 13:07:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9C945609CB;
	Thu, 17 Dec 2026 13:07:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A99761F00936;
	Thu, 17 Dec 2026 13:07:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512852;
	bh=7LrgXb7qC9zJEXZ6h6fFP9rkaH9xppMkktyLjYLvRzA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MBkeuT7kUdT4M5nTP/TlgJxpFquje3KJNiM4PXbvm89M9RgsU2H7AiIyJRZHze3YO
	 IGMD9MKcOeoL3AeuPbkU96Oeiy0IoFbNFpS5oFu60l1FejVibyREWVDpcZsg4Vx/I0
	 ZolmcYAP1vPgG2+6/Q/hv18JMp7hOFONJ+6ObYozXDPiq0oc1p3JHpLile2o3H2ABN
	 g+Smn77u/2YrUzqYpfJj+tSyJ0eha9sBbYr4QGwIjrjqYXJDCc6Y/Cy0V7rSuIJCnR
	 qpD9rlXJFkN2jHK9/dVcXytLsi77TEtnlckon8YUg8OXP6loRYxuhmHVPnROFNynzR
	 DBC+oNN0tv1lQ==
Message-ID: <sashiko-outbox-275296@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] arm64: kexec_file: add EFI zboot image loader
To: "Mukesh Pilaniya" <mpilaniy@redhat.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <tatashin@kernel.org>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Nick Terrell" <terrelln@fb.com>, "David
 Sterba" <dsterba@suse.com>, "Chris Down" <chris@chrisdown.name>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
Cc: kexec@lists.infradead.org
In-Reply-To: <20261217-zboot-loader-v3-1-3937e270e58a@redhat.com>
References: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
 <20261217-zboot-loader-v3-1-3937e270e58a@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:07:31 +0000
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: kexec_file: zboot_gunzip() inflates and CRCs up to 1
  GiB without yield
--

commit 32ed7b7aa7b41ec96bf328a29332d31591905ac1
Author: Mukesh Pilaniya <mpilaniy@redhat.com>

arm64: kexec_file: add EFI zboot image loader

This commit adds an arm64 kexec_file loader for EFI zboot images under a new
CONFIG_KEXEC_ZBOOT option. It verifies the PE signature over the whole file,
inflates the gzip payload in-kernel, and passes the resulting Image to the
existing arm64 Image loader.

> diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zb=
oot.c
> new file mode 100644
> index 0000000000000..e7b4315d45941
> --- /dev/null
> +++ b/arch/arm64/kernel/kexec_zboot.c

[ ... ]

> +static int zboot_gunzip(const u8 *in, unsigned long in_len,
> +			void *out, unsigned long out_len)
> +{

[ ... ]

> +	strm.next_in =3D (u8 *)in + hdr;
> +	strm.avail_in =3D in_len - hdr - GZIP_TRAILER_LEN;
> +	strm.next_out =3D out;
> +	strm.avail_out =3D out_len;
> +
> +	rc =3D zlib_inflate(&strm, Z_FINISH);
> +	zlib_inflateEnd(&strm);
> +	vfree(strm.workspace);
> +
> +	if (rc !=3D Z_STREAM_END || strm.total_out !=3D out_len ||
> +	    strm.avail_in)
> +		return -EIO;
> +
> +	/* Check the payload against the gzip trailer CRC32. */
> +	crc =3D crc32_le(~0, out, out_len) ^ ~0;
> +	if (crc !=3D get_unaligned_le32(in + in_len - GZIP_TRAILER_LEN))
> +		return -EBADMSG;

[Severity: Medium]
Can zboot_gunzip() stall the CPU on non-preemptible kernels when inflating
and checksumming a large image?

Neither zlib_inflate() nor crc32_le() calls cond_resched(), and out_len can
be up to ZBOOT_MAX_IMAGE_SIZE (1 GiB). On CONFIG_PREEMPT_NONE or
CONFIG_PREEMPT_VOLUNTARY kernels, running both passes without yielding can
cause scheduling stalls, RCU stalls, or soft lockups.

Computing the CRC after full decompression also requires a second cold
memory pass over the entire vmalloc buffer. Inflating in bounded chunks
with Z_NO_FLUSH, updating crc32_le() incrementally while each chunk is
cache-hot, and calling cond_resched() between chunks would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-zboot-load=
er-v3-0-3937e270e58a@redhat.com?part=3D1

