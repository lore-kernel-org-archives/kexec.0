Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700C8606A330
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 13:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rslixPHp;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=h9ZmvSFd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4IcntPpBb6oZYcZN6gD5cJmfr5ALaZ0ilRncc6EEqlQ=; b=rslixPHpy/VvAZF5rLCdjXT3+m
	8fyXz+jiy0P6PqNzOYVeyUf1dkzBFA7RspZHLbD44lYwqClnygIlXvCXPZ5gUDBQZWXvyQOHKWNsn
	9+d7uBnGl4ja9J1iasc+zDK8GLhjnuFvCGs25JQ8zxxTc+ioi55zJSo6QdO73Avt4vr9+5W4enM/r
	1E8g1rVDHZHetooQFdgdPK0G9fuELTlgOes6fES7hxN1SuK/bJfejaBAS3gMOlEK9SOXOQ1lTPLQo
	kkYG00xEO1FYA6kcft6Ow/g8uyBKARxpVD+Os4AdLgr3UPJuXOPyo0QHSY8UoewsqkU1zje92JwSt
	lHNE2BSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHd9-0000000C6iI-111f;
	Wed, 09 Dec 2026 13:22:47 +0000
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHd4-0000000C6h6-1Cqb
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 13:22:45 +0000
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id DAF5B3F86F
	for <kexec@lists.infradead.org>; Wed,  9 Dec 2026 13:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796822557;
	bh=4IcntPpBb6oZYcZN6gD5cJmfr5ALaZ0ilRncc6EEqlQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=h9ZmvSFdsdzaJsNAgZG4eTsWANCkrIGtQTxW3I1Y5t2FZYJBqVI3lKA96UKTAqprO
	 FGiAGswFHFF2/ORbZ+1A257M9dF81f74wX9ozN6orUzNOC2iWoF2Yjod9QiUvrkva5
	 jW1zwQpTVziOAHWxtgjEv0+gmkvhM/huOBZS/lKJZE14y7fVbfkBdhpHWwz9IEzCBV
	 nCDP4Slr6qR3XHvCg+khyt/WHezfU0e52jmjrf6XigJYCNn41y0jnu8jL3HQ2Zon6f
	 Y3SaZt+bxjJdhEGEvHpbMyBU3i/Fe3sr+Dhs87PelHaEQbNNKzu19kZkBmcgTB2Mcl
	 t+ccQnz3Ibxq8ZeiNu7MzKSfnoT3V7w3sB7nheCVuld2YkUlXhMBbK4FhASo+3izYH
	 hKFNSTHPY0siIs7+2QavW+nw314LD8mvP/LhQD05DH0v8Ec7lDaB1q0CsqFLiHYy0i
	 cbglN+g6Eou9qqqX0HM7jpgv7UQ3CaAH5HrjQz1GCw9ZNnp/IPeipNZpXSz0/rNdu+
	 EOypgQRrKbi5/u+ZedY+plJ9KwztzUaVPQ01cuAzIRowlqOrtUefs+oso9poiLHWwi
	 EU4oRqGx/8De0bdltxnDGxn2cRwH2zPP3NwARSkVur0FXmMWMWD1nP3yKPGTe+MRmj
	 O1WPDV5OI7ORQdA3CFSOVi+4=
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a80bd45e1cso3663435e9.3
        for <kexec@lists.infradead.org>; Wed, 09 Dec 2026 05:22:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822557; x=1797427357;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4IcntPpBb6oZYcZN6gD5cJmfr5ALaZ0ilRncc6EEqlQ=;
        b=Na5YyIdFcisZJiMu1oNFhLZHGzcEx4i0PBRlX/g6vMH05phFOTcRRjimEsc/czZDio
         5rkTBNZYSEzJu1RrDdN++69CgmEjo915nwu2oZvC4KYnkJX1dCAZxf+IzUOUQbnkd/so
         N5/rUut4MpusSTQENtK8x5G9kDvEDHj3h/02+UtA6NwZRWsOZNDL9K1yojUwFb+EAQGu
         yoyHZw6oAd9kpRcEgV+RKIAotEhXIkyDm2EVRwzQMAdAbnk1SVusajoXKrqXPyrTO1Yx
         lYwuXECGty3zlWQug4Aek0+0jGDEAI55XN5jvWkxZgXXv6R/Ithc4a23WCEeFGJpsNSl
         /DhA==
X-Forwarded-Encrypted: i=1; AL+hErED9ApX5cveH4PJ40zOrwJyLpAEqAKNeKbm5n4N/ISi56ByRSPNf6d3TcwD9eqHEemgQrwE3w==@lists.infradead.org
X-Gm-Message-State: APuU4Z+jqm6H4tPPZcrdCbczeFrKU62B/Vp+aManT9iu3Rm85fDauZgj
	6NRKvpoCluY6xrLdNCXVnAgAa2GCeUV7mfsbGVF3Ug3HW+0Z4LL/tu97AXVqt5EQY88J78Snp38
	F9X4b/ZaD+GcJ0W2Ag5dLS/f6G7i6FfHhPMozcJAJjAdQ8I2Zxx3PhdJOFMoKBseJlfsLAWySMT
	RuaQ==
X-Gm-Gg: AZFdTZfL5Ms5i8iuNS833KsCt1QCND2NPE35avbTOn3nLqKqvYSG1qQayeQ986SU0iw
	iPe32odRZa29eDvjbJeQKvqNQlnZc5Mpd/XB9KwfWoHTYI20SC3LRPo7vBmIXfeKdKUSp6+OSSu
	nDc0WqCHDfIPNMlKPDGRpFLCMOR2vIxkx6eny2dp9SN+7ZTPE6eS2vTEh6GUoWF5G1qgAiOXhTB
	arOtB7C2QMIINzBdLiSYQQgGRI19xdj0REmWjvuF/j7KsysEwCrAvEnNfxpeowmUfBR0v69uWHh
	cPXFNSKCZBq1VY2EOdfVvwM27lpNDa+EcqaC7pM1uhDRe/kcshvnzjd0lIIF7EFAd1gIRaZVvNQ
	ZybrhXgyV4dasTZT6cR3NK5zgcAcWxB7kwCgHpDIPUiN+rWwhVOnBVs8=
X-Received: by 2002:a05:600c:6708:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bc0ed1e19cmr53461465e9.16.1796822557446;
        Wed, 09 Dec 2026 05:22:37 -0800 (PST)
X-Received: by 2002:a05:600c:6708:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bc0ed1e19cmr53461185e9.16.1796822557086;
        Wed, 09 Dec 2026 05:22:37 -0800 (PST)
Received: from px13 ([2a06:5902:822:4600:2d7c:fdf2:7e43:57c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dad07bsm31097725e9.13.2026.12.09.05.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:22:35 -0800 (PST)
Date: Wed, 9 Dec 2026 13:22:33 +0000
From: Chris Bainbridge <chris.bainbridge@canonical.com>
To: Efe ata =?utf-8?Q?G=C3=BCl?= <efeataguljob@gmail.com>
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, jasonmiu@google.com, 
	pratyush@kernel.org, graf@amazon.com, ran.xiaokai@zte.com.cn, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org, kexec@lists.infradead.org, 
	linux-mm@kvack.org
Subject: Re: [BUG] KHO handover hangs when memmap reserves PMEM
Message-ID: <axlVlmQklrx8Tw2V@px13>
References: <CAN6aPnzv5aWtwwczjnOYEGuoCXLkZ1y89Pz9Saqh5bbowz=iGg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAN6aPnzv5aWtwwczjnOYEGuoCXLkZ1y89Pz9Saqh5bbowz=iGg@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_052242_719089_38E3601E 
X-CRM114-Status: GOOD (  11.85  )
X-Spam-Score: -5.2 (-----)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 11:10:30PM +0300, Efe ata Gül wrote:
> Hi Chris,
> 
> I saw that Ubuntu 26.10 disabled KHO by default as a workaround.
> Has the upstream handover hang with memmap= been fixed, or is anyone
> working on it? I'd like to check whether it still occurs on current
> mainline.

I haven't heard anything about it since this thread back in October. If
you've read the thread then you know as much as I do. For the purposes
of Ubuntu mini ISO, the workaround was sufficient.

