Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC53606A32C
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 02:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BOuxQ4LO;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dhCpsr30
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=36zdfimpzss5eR53etbmZf36AoY9MlMAiMFaUwcAGGg=; b=BOuxQ4LOS+YRxYkxQbRW7H0vD3
	TdHhsHGnfDI7Sa5fHfBPkOT2eDIMJXKbvj4Uww9q2I/WTi+NPSuAUINFDKUNNdWnJ/ffU4I4JX/r9
	9vguk21s4VYJmxJIUAqe5OehCdkF08fABXF8c1GQa66HqSaJZ6ZPMGdvIZSijZ1ovRQIbLsjm54Vl
	cWuxU0ez5nkwMlCTikAevYlyEecJVp1LKK0vtOQ9bXxgBifEyNl32UkESv9yIz9nkJoHWRqQvr/Fi
	ksBwBn7cUFifyOQ/eJ9xzxeM2W8NdSvCXRbK+o4PaSRnTs2tDZyvM/KFMU8lxtLfmM9gGVMeO0DTN
	2xdhwHoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYx1p-0000000DIOI-1Vnc;
	Thu, 03 Dec 2026 02:58:37 +0000
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYx1g-0000000DILp-33KR
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 02:58:36 +0000
Received: by mail-yx1-xb12b.google.com with SMTP id 956f58d0204a3-67921b515a7so14048862d50.2
        for <kexec@lists.infradead.org>; Wed, 02 Dec 2026 18:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796266707; x=1796871507; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=36zdfimpzss5eR53etbmZf36AoY9MlMAiMFaUwcAGGg=;
        b=dhCpsr304PlWO+ZZ4P9mKWavHmJtSFl246aaEcK/b1jBCbXLvImLxwtZT1X5wi3o8V
         eEL0zzamVp+p4+UxnyjHIncBoIW5YY7fYWO41NzSsKkxvZGPpsHf2brbXFrx3XSyM/tc
         tQZBFVcUaz9Rwbn1mhpv3Sx0vjbYynJij7GhA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796266707; x=1796871507;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=36zdfimpzss5eR53etbmZf36AoY9MlMAiMFaUwcAGGg=;
        b=Bicji/sjqdjlaXHGfu5oe9Xf1LMcBWkTEPGFzP5WQYnbv/uQNse9z7WSgGPzLQEzRl
         qMpDB0aPWSRLUX1u4sOrTrT+i8nW0lv06eCIVadicYOPJPU/YRGXcTlFum2RZn963JfP
         5nDHzG0SMlsXsFHvaD/3zIOf+/1QtODA+s1+joCFIbIaMkeU1LXE/Y40Uv4Mg9CxjXZi
         9KGcGG1nUIuJ0L/FDKm+/eJBRrc0/smRQZFstOEj1DzStVEkkJdnesl+siLw/n5LK5Zm
         RFtdTHeOjUO9Wppfg16bC103RXzPlBW9+5Sdc1e0HlQuLSk0++EEKr5rKKi7WmtgXFNV
         6Y0A==
X-Forwarded-Encrypted: i=1; AL+hErFNqAu/zMt6Ga7p2DGg6W7cutVQW/YCKPt8j8wGcJrt5kOL7Nmj1zTP2m+YIZb7EXsMUFNz/g==@lists.infradead.org
X-Gm-Message-State: APuU4Z8vmFfXnDV0TJglhoALan/Q+rcfGEMwQg3h5QnX2QGPRu9GJ86S
	b64RvrkPg7OVIFiYXpHICfu1jee3pC3vEGqOc8nLNn9KLinBSnA5ZlyPELiJBkuammE=
X-Gm-Gg: AZFdTZdED6cYCZhtQxQwU0hIhTQWrx0IyyEsYCXsHnMIrMZtMzyDwKwsGmWXjIj5/3s
	udVAsNg32C45i+fx4oo2y0Qr6SPDfZsMlfUl1I2+8dp+MDNNRev+60m8aEqFLRO4b9sbVzdYjET
	22tW7ArspYRQqgZosJeflZjqbLjXqL1RDIDlUKyakP225Y3i4m4G+C5CsDmXDB7kLZGQg24J4ji
	Uq/zemhZ5Y+b3MjWOpIa4XG+k+wSu6k7c/uvekfNbqI3qCElr/fFubZZWNs5BTvTle6h7TRODUF
	yssoA3hXXVu267HhT9TaLouSxNCF8K88ENQyvQ2TaznX5oYeaq8rqIrGwz2gAjoln3HwyZO4Sob
	ugF9J/VTRfNDDVa3WFcivxqFG7d0VtSkFzDUVpJZT9BKIAR1bep6iAn0UlOCOdUUDOT/yJtYlDf
	OG+vkInOZ7ke1Fq9GMb8MgWcMh+Zp2rjknic4GAVpUwgDZIcWZvQITxTff6imW2hWT9plKd+1Ex
	U66lvJBvn3wOf3cyNDOjcpLzfcQRH5MyaBMJUoGbuVoIsaBhQoweLsVatDNJvvlOvAgYneVUbcA
	08PzDcOg/UQN/ELipgDFhDFuJy1HKW1c4JPhfTQflsIsrruPdwC2po4+m80Qgtvj5lYYA19UEqg
	Qd14O9Qk+9ixFVDZH8ZvzDs9v7jBnLIZuPhoXFom55MGlXbjo19U/JF5NJn6Nsf9i/PHaAaoaZT
	katdXlZNifq+Og9nqK9FCv/+zk7nK1Y2JL87sBIh1rXKm1ZuFvXIxphc7Q2iCKPJ4eBqq5JJHir
	0YAfRPedOlzHGfXQ9zDWtCjgzPqzGCwBVahzYNLG9Pq
X-Received: by 2002:a05:690e:4012:b0:67c:1907:5933 with SMTP id 956f58d0204a3-67df444f760mr21435712d50.75.1796266707437;
        Wed, 02 Dec 2026 18:58:27 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3354fe3sm18920048d50.10.2026.12.02.18.58.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:58:26 -0800 (PST)
Date: Wed, 02 Dec 2026 18:58:23 -0800
From: Chris Down <chris@chrisdown.name>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, graf@amazon.com,
	kexec@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH v2 2/2] kho: drop the handover if preserved memory can't
	be reserved
In-Reply-To: <2vxzfqwgue7z.fsf@kernel.org>
References: <cover.1796126791.git.chris@chrisdown.name>
	<58bd4ca045b33b71cec8509e893f4ff81e372dc7.1796126791.git.chris@chrisdown.name>
	<2vxzfqwgue7z.fsf@kernel.org>
Message-ID: <axDazymM1A9r6xZ3@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_185832_483794_3BAB9E27 
X-CRM114-Status: UNSURE (   7.37  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pratyush,

Pratyush Yadav writes:
>Perhaps:
>
>    KHO reserves the preserved memory, but that happens later. Handover
>    failures can leave it unreserved.

That's clearer, I'll use it in v3. Thanks for the review!

Chris

