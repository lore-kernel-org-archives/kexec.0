Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD88606A32D
	for <kexec@archiver.kernel.org>; Fri, 18 Dec 2026 09:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QRMB+jfF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHGy/XhE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GMaT4G2CZr2HGCgRfII+NR6RW19zr8t9rjXnjjFLPew=; b=QRMB+jfFyzTDYa
	wOFfGPbQNh3zLJNYbx1Tt/riOEJUWuJ5KAzYtX+qox3tHJVQxnTVfxonu9jx5Z1ytptf6i8zpnizx
	F+EI82VcN58V/7XBFg7SLV2eg/P+Ylw3SVOrUEV2hDm4kNVd/VmhuvsUeK3/zgbCKL5X6IuPbB1u0
	J6JwbuLBcHvo6nEGTVKhqjCd4ojg/eHQkPTxlHjtWOs+igYP7NVxEZKn/Cul5RpBwp3pM2aGbUJPv
	1o1Lc358/FeANHUj8nAD4ufPfBBjidrSJHd5dxCY+vLugIRg8MnE+ONkQIghas1UN2hzk9WL7y2Bs
	5J7NF/6+fgstFarS+h0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUAr-00000001mov-37sl;
	Fri, 18 Dec 2026 09:22:49 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUAb-00000001mn2-1shG
	for kexec@lists.infradead.org;
	Fri, 18 Dec 2026 09:22:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 856D942A54;
	Fri, 18 Dec 2026 09:22:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3F831F000D9;
	Fri, 18 Dec 2026 09:22:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585752;
	bh=GMaT4G2CZr2HGCgRfII+NR6RW19zr8t9rjXnjjFLPew=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EHGy/XhEVRP3NBzi4Ren6Ul07gi+9me81ubVCsBB2UU9+jIUnTOAhWYo2KlUYcFil
	 rDTkTmsCpDRd2V2mose7LKBpfet3DhGdKqKzGpdkKWwqpxqTBQHiFFghFKsIRoetEF
	 ZhFEkPux2mSyP0zCnreflcwS/9YnyobbC+LRF9ny5h9KCQuJQSg83pKfDaDdjwuJn4
	 A9t4xM4M4UeiQjE/fyBQ0M1xIBBso1lEAfValDLK02BQkvBPWu/ToOmyMChWfowaz6
	 0zQfGx2SZrZQq9yYzt5/w5XQJTnxwVNXR3t5dWE3N+UH0VXB3a1ybGYaOCv0V44U0d
	 HFpy8FZxEr/cg==
Message-ID: <sashiko-outbox-277152@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/3] arm64: kexec_file: add EFI zboot image loader
To: "Mukesh Pilaniya" <mpilaniy@redhat.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <tatashin@kernel.org>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Nick Terrell" <terrelln@fb.com>, "David
 Sterba" <dsterba@suse.com>, "Chris Down" <chris@chrisdown.name>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
Cc: kexec@lists.infradead.org
In-Reply-To: <20261218-zboot-loader-v4-1-40c431cd185c@redhat.com>
References: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
 <20261218-zboot-loader-v4-1-40c431cd185c@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:22:31 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

commit 1a260b0e8212ea3609092b3a3505b552e207d22a
Author: Mukesh Pilaniya <mpilaniy@redhat.com>

arm64: kexec_file: add EFI zboot image loader

This commit adds a kexec_file_load() loader for arm64 EFI zboot images
under CONFIG_KEXEC_ZBOOT, verifying the PE/COFF signature, inflating the
gzip payload in the kernel, and passing the decompressed Image to the
existing Image loader.

> diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zb=
oot.c
> new file mode 100644
> index 0000000000000..e7b4315d45941
> --- /dev/null
> +++ b/arch/arm64/kernel/kexec_zboot.c
> @@ -0,0 +1,271 @@

[ ... ]

> +/* Inflate a gzip stream into a pre-sized buffer and check its CRC. */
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
Can zboot_gunzip() cause long non-preemptible CPU stalls on kernels built
with CONFIG_PREEMPT_NONE or CONFIG_PREEMPT_VOLUNTARY?

Neither zlib_inflate() nor crc32_le() calls cond_resched(), and out_len can
be up to ZBOOT_MAX_IMAGE_SIZE (1 GiB).  Loading a large zboot image on a
live system can hold the CPU long enough to cause scheduling latency spikes
or trigger RCU CPU stall and soft lockup warnings.

Running crc32_le() in a separate pass also forces a second cold read over
the vmalloc buffer.  Inflating in bounded chunks with Z_NO_FLUSH, updating
crc32_le() per chunk, and calling cond_resched() between chunks (as in
kimage_load_normal_segment()) would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-zboot-load=
er-v4-0-40c431cd185c@redhat.com?part=3D1

