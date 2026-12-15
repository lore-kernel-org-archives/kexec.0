Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54286606A33B
	for <kexec@archiver.kernel.org>; Tue, 15 Dec 2026 02:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SkNIU4x9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SffrOQT+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B3VwLIN6ybLI7vKizZFK/h8x5GuYslZpLTcJINau6hw=; b=SkNIU4x9WY4bDb
	ki4SN8NUmdtbpywVPYiCCbdw3aW9UEXR/T+1nUlloyeX2T73edB/YkmxbOhCmWnKbjOMDAYJvvfBD
	OU09NuoTS9kQYnVwhLqHJtmf7CQyROKJR497lUjA13bCungniV1ECC+Me8nV9Xo+k4h8Ie/9J4fia
	y6fguG3j07e897fdLLXYIYUhxjNdXOS2vtYhR/8MzZTg1G3Q35MW7SarYb3Ud8BkvE4w1hFx5ZL/t
	ru0RZr3aMVaiwcTR/D3d2H4xDbgIa4g6A8uWdNqMFcd90jSQeho+/oop1FP+hImECN7Dd8opQ6NOc
	4b5Zt7g6+k8uBNRc2d8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdINK-00000009S8F-1JVJ;
	Tue, 15 Dec 2026 02:34:46 +0000
Received: from mail-yx1-xb12a.google.com ([2607:f8b0:4864:20::b12a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdINH-00000009S7l-3h6P
	for kexec@lists.infradead.org;
	Tue, 15 Dec 2026 02:34:45 +0000
Received: by mail-yx1-xb12a.google.com with SMTP id 956f58d0204a3-67db3a48dc6so282492d50.3
        for <kexec@lists.infradead.org>; Mon, 14 Dec 2026 18:34:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797302082; cv=none;
        d=google.com; s=arc-20260327;
        b=WsU6EINxfs1q4PLP3hcS3sQCYUb6pnUlPt0jdO3xz2j978Xlssb1IPHgMTOSWLQB93
         wtbhfvKs7/9dJpPIbGjRHokUhO1+O8OpsVi1RISjWYZfQpEZrUhqJcQak7PgFq0y5qUB
         FpDYzwG6O8nvQ6HKTn1hC6a1ATWjk87IUTDIj7jYE6sfXNFCwfhEFJWgJIRsTJXcDVRC
         lCMGerWVr6MBFQvWr3EI19R2MgkesSmGeaZAY40s7gBwj7xflZx7UBVkGTA31DY3in2L
         XJCUf8Iz5R+f3S2VrS7TTkBPNDU3+Pik6mQT3a/AYBcHKXHuAvoTjEERYLy0XArrGqME
         9qGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B3VwLIN6ybLI7vKizZFK/h8x5GuYslZpLTcJINau6hw=;
        fh=2xTsvI18fYPVis3705R0oIdC8JlrBuzxxdb76omg2ok=;
        b=bV1eMZLzzy5KkKBZ65ixUwVMy+Mvtt4t0GYf7cRpQ7dfb2l45Y7JpNJVHjSLwto7lQ
         cBJPnD7xQY9uTbYfQGP7c0q5mfUIPXVUaiNB/cN1CKFgULBqm843Og8SrMnOZvbxy4uj
         6i4/SzoaAqhlM70qqlElkeUCuhpERlOca88FlTcUztseneNWrZ22zFrfhnyCeWoWO0VD
         7dT192Fr2eahShPawF9RAB5lWxFzUxooRDSMILfTi/hrX5j9vXWPnIZhckNyHbQJR7WY
         SFmIQP99UBMd6fzkqEzqSl8G2Niqm7bwFXg8ulyMKVJdeXs8lYAGK1F02iHmCyDDk/Qw
         Z0wQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797302082; x=1797906882; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B3VwLIN6ybLI7vKizZFK/h8x5GuYslZpLTcJINau6hw=;
        b=SffrOQT+OJF6fZ18xx2jIUTHkFaDnaxzHEv/k4iOipfdbopO168IeqIobyu+/KVPZM
         pRn4ZBiUBoz6ZIeY1l4Tdke4w29xoyt4Iz/JxHUuhheQzduU9ny02qCAUNlt7CcjVa3K
         qDhk9/xViZUwbQxyVr27d5znbtaDmtj46xxX9CaSWZLSM2UWa17VpAynkEbBhTHLet2d
         2d4HaFEzrXi25feMhxxOa/2kI9Nj1p41fQ3ZoP3sl+tDnb4GuL9wZZVwdzjyOBV2teFj
         Fs+Olj9bNS1JojbHB3JcWmXnFjVnhcDaQgsRIa55+4hzlXwplgZ2Q6AQEjFCM/JNItiP
         y9gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302082; x=1797906882;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B3VwLIN6ybLI7vKizZFK/h8x5GuYslZpLTcJINau6hw=;
        b=KC3N8SC8CSVU+lKVw8e7Mp+gwrOXo0H1sB/cOniGioVFHoHOkoMmXlGsFWhTGVyxKb
         z2ZkbpPZoH/iTfp09EvzJ6cgfO2g6fj6qN4PN7IQZgieORZ/vSljaEb6SwtXQm63bm+w
         poYf6bcA8I1MpuBeMD+DWE7v3g4TlJdf+/T/qdf5ouW1X862QMA+c5+k1t9lwii7oVTn
         ILyfGKiKPq894hw0Vhx8BtHlvnNl3GtMmDXVCFN/Ke+6oLV8kdylMjey1Cq1W8AnLHec
         zoTPhuJYOFOFlRU6E+qOcAmnh+0TfYo1/RuJhPzV4yuxF60pR5UeMMNiBieWPW52r0VT
         cYww==
X-Forwarded-Encrypted: i=1; AL+hErGUAkHolwHrPvIV093uCJhDh4hBwkw2/RS9O9vGkPnAoYnBRL84N2Hs7kAfcqmRqDORvSuu5A==@lists.infradead.org
X-Gm-Message-State: AB4q+uHJ6DRAyFUVSmK4ESb0XvXpaEBEyivyri35cTr15K/gDDEXZrLS
	rALSsvLQ+qATItmok+G7B3LqmYidPkcff3pQCMHkkwDu2NplU0wtUrrwLMJwV67tnzEzRto4ps6
	uGad78I+MkdYJ4F9tT6teW0Nz1JuOiL0=
X-Gm-Gg: AZFdTZcA5PkM5/m8jqUXAlgT/h6yDWPlDGBU0P5Y0rbKSQJDsBNJkrCpL1mZ2b1TNiA
	7IlHQQqrmZPqOITAd7Q4jpKwCdA/h9bYD/ww0nTKw7wZ8oMgNfs7PBulHOvAv4yxhgUGs1hBQ8L
	J5V1AkQ6tHB74Pd81Wi1xYlPgAcxnGRHC/X9IFdqykEKE/6IwkFKENqcl9Dpm5W5E8SCnhimEMR
	bL3hkZIKRCbmcUKn+qbZzufeV6ijOWVnfdGVt+7EKuo2b8v9li0RiACG+zRMLtd4B7oT5aZfp46
	vymsq4Zkp24wcCsxSTqQ3pWz3N345lRPvMidxWjeosn0xxF4N72PtO1a5Fk8kkTRj9k+k668L2Y
	xHeiKK7HDdICz1J1StJixGq5BzsezjZ+ZdZJ/pvjJs7WPbaOA+TGygChwvwHkq3DokYQ3/nCBdg
	oJ/Za6O1YJQIV4gJVUWlOUwm+OwYJ9msqlkQcfOxSEd9OsWNOZQLBn9JgXV/0dLRjxiz4e
X-Received: by 2002:a05:690e:4791:10b0:67b:e78c:43da with SMTP id
 956f58d0204a3-68067e1f8a1mr1705653d50.122.1797302082331; Mon, 14 Dec 2026
 18:34:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214174009.95841-1-ekffu200098@gmail.com> <20261214174009.95841-3-ekffu200098@gmail.com>
 <s7gizxnhnemalm6oam7ymm6nmwavjmykceq6v76mjg32dvtqbx@gl4ychxpujrv>
In-Reply-To: <s7gizxnhnemalm6oam7ymm6nmwavjmykceq6v76mjg32dvtqbx@gl4ychxpujrv>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Tue, 15 Dec 2026 11:34:31 +0900
X-Gm-Features: Aa3M54rhNzsvn47M3X09URhP5H7j9CSse7iIl4Y_HYsQUw0Xihiak3DuOjkayTo
Message-ID: <CABFDxMHJm3EzA8oZGZUXfuqM2f8Pha366MdLA2-d+P46X+z0UQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] crash: fix wrong reserved CMA size in log message
To: "Liam R. Howlett" <liam@infradead.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Frank van der Linden <fvdl@google.com>, Jiri Bohac <jbohac@suse.cz>, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Michal Hocko <mhocko@suse.com>, Vlastimil Babka <vbabka@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_183443_934555_DBDE418B 
X-CRM114-Status: GOOD (  21.53  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Liam

2026=EB=85=84 12=EC=9B=94 15=EC=9D=BC (=ED=99=94) =EC=98=A4=EC=A0=84 7:35, =
Liam R. Howlett <liam@infradead.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On 26/12/15 02:39AM, Sang-Heon Jeon wrote:
> > reserve_crashkernel_cma() prints the requested size, but the reserved
> > area is rounded up to CMA_MIN_ALIGNMENT_BYTES.
> >
> > For example, crashkernel=3D128M,cma on arm64 with 64K pages prints
> > "crashkernel CMA reserved: 128 MB in 1 ranges" but reserves 512 MB.
> >
> > So print the size of the reserved area instead of the requested size.
> >
> > Fixes: ab475510e042 ("kdump: implement reserve_crashkernel_cma")
> > Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
>
> This just for a backport?
>
> I think this conflicts on mm-new?

Oh, I just missed the conflict with Usama's work [1], which is already
in kexec-next. I don't think a backport is needed for this. Please
drop this patch.

Sorry for the noise and Thanks for the review :)

[1] https://lore.kernel.org/all/20261106165142.2847916-1-usama.arif@linux.d=
ev/

> > ---
> >  kernel/crash_reserve.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
> > index eee37a11380c..84b8d31cfc55 100644
> > --- a/kernel/crash_reserve.c
> > +++ b/kernel/crash_reserve.c
> > @@ -500,7 +500,7 @@ void __init reserve_crashkernel_cma(unsigned long l=
ong cma_size)
> >                       crashk_cma_ranges[crashk_cma_cnt].start +
> >                       cma_get_size(res) - 1;
> >               ++crashk_cma_cnt;
> > -             reserved_size +=3D request_size;
> > +             reserved_size +=3D cma_get_size(res);
> >       }
> >
> >       if (cma_size > reserved_size)
> > --
> > 2.53.0
> >

Best regards,
Sang-Heon Jeon

