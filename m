Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328F9606A32C
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 09:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RZAF9zf4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUEuhgiw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=egq41BCpbqpu4NmLUsn+1AACnbXUeU2MTVMC5r79Rs4=; b=RZAF9zf4WUvV51eo3qR0J+d+ku
	Emxl4pyDCe0Avei5c9vbleNfmkGmXl681Hm5XD5CPaO+p9R4A0DpL1w+j/6gvH0UFj/UAqVn3XnuZ
	Fm0xtS+sVlGI4TqEMMjKj7jsAEpv+r68JoXNNDaWRd+9OGcTbb5o9kYMCU8ZbBL9qJ/pQRDiJ9EbM
	e/M2NHuhqDKyywdqw0R9p1m9sqx9avXQqQX/5c35FcHNgTJIEz+mD5d48czP1TZZ4ngwm5LUzlsej
	XhVgz7wz1nxVr1QJx6uAqGsXWm/V6JfBu2LVRE5b17dq0FrEtbyafm8rfj6bsYFGbi6EjJdXuF8fJ
	N/CFbo3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ35c-0000000Dz9t-0bxL;
	Thu, 03 Dec 2026 09:26:56 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ35Q-0000000Dz6G-0Tqo
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 09:26:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1B93E61DF5;
	Thu,  3 Dec 2026 09:26:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11AD61F00893;
	Thu,  3 Dec 2026 09:26:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796290002;
	bh=egq41BCpbqpu4NmLUsn+1AACnbXUeU2MTVMC5r79Rs4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FUEuhgiwDcmgr0+3xQSLtegz7ydrzISzyJ5tpLXET1LLcgo8QV/gBXM3GaV+n31e4
	 FMah9yK5tvA+TcYIU9bfpE2bKunHMsE5D3qwU81azSv9HuUMxyn+W4gTa9vHsliWzh
	 NLGO3CMH/URBkDReIvl6lSYQngTNoF6GA2Vj88baxht1/MPN6fuwxqmjStrsd+/QdE
	 xNuoqCTfQiKGTdlvN6CGc8tI1YwcS7XP9E684LIUqHHLHVKFHaow2VmJFIL7udZeQ+
	 E7dE4MYaMl7emfjcRkCXirewjH8RvXyTk54/pTZ4uBV2IzWIDVp83PIPLR+d3SYqKv
	 +4bHzj4qd2q2w==
Message-ID: <sashiko-outbox-247459@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 0/4] mm/vmalloc: Reduce memory usage and speed up
 huge vmalloc
To: "Wen Jiang" <jiangwenxiaomi@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Uladzislau
 Rezki" <urezki@gmail.com>
Cc: "Barry Song" <baohua@kernel.org>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Anshuman Khandual" <anshuman.khandual@arm.com>, "David
 Hildenbrand" <david@kernel.org>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Leo Yan" <leo.yan@arm.com>, "Xueyuan Chen" <xueyuan.chen21@gmail.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Alexander Graf" <graf@amazon.com>, kexec@lists.infradead.org, "Wen
 Jiang" <jiangwen6@xiaomi.com>
In-Reply-To: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
References: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 09:26:41 +0000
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 3, and 4: no issues found.
- Patch 2 ("mm/vmalloc: add VM_HAS_HUGE_VMAP"): 1 potential issue (1
  Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202091212.3637=
55-1-jiangwenxiaomi@gmail.com

