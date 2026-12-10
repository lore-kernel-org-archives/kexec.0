Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765D3606A31A
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 21:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1t2moQMU;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=T09PVDIE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NcUbtkfOLYjlfwqZ0JWAdHjUkrHTGwa9ZrGM3p8GZME=; b=1t2moQMUP41LPzMdNak+vbYH0A
	gOqtKjKDTFs+Qs5q5abzxUMZTfo1yOIt8TfGIn/ar4s6W+oYHoAbrQ+6leeENaBGQo7y0HL0yXfyf
	hVni/mHQ7naVYyunzHUSmil4+rFkhA0tjdk8OE89C0IkaizeBkZS0yr7sq+THS2QO3EbBA5w77eXM
	LkTh1HdqE8hkRlTU7iFXpNB3WsGJESQrhweO+DxtHvYUtqpz2y15rDNiFLfwfsXrnuDBtDNbYrOvB
	WKb4KjHUBU5xwwsYQwZ40bm3yY5BZE/DvsSGB+iFUH0wbMlQoig9mDHNIYPRoayE89zW7uEzbPuah
	LsW6hD7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblxS-0000000GjmK-0EtG;
	Thu, 10 Dec 2026 21:45:46 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblxO-0000000Gjko-1WA4
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 21:45:44 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so44636b3a.0
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 13:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796939141; x=1797543941; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NcUbtkfOLYjlfwqZ0JWAdHjUkrHTGwa9ZrGM3p8GZME=;
        b=T09PVDIEIkg61hON3pEwnnBEshNH9pTwGAiNf0wPlz4V+xl3d+CbNhDxIb6KDYYMph
         s/Gl6CZdCtBuweSJ4LxRFg5Ij6hUEaw6Eo1ZwqByKQFxGILKpg7V5s4EEB6PusmQ/iOB
         v90Rdo3s3Pj1TRP09YbJ2gUUDaRs4mRmzdqGIw3eKFHmOjHQUTRFlc+nvzxE64fJg4ip
         sphCZiF3Y00zPiFYqHtkYE9UeQZWqOpFqaKF82i6+J1i8mQQtvHduDQktlrQ/zTvdKwR
         T6xAFqkUhInNk3jekFX1Oe+OTIXA/FSlZm8kPTkKciycd2snL0LQkNJ7hBxeWstJ879q
         L4jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939141; x=1797543941;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NcUbtkfOLYjlfwqZ0JWAdHjUkrHTGwa9ZrGM3p8GZME=;
        b=jX3NhCgEc8o2G2rLwkeuzdv2NLmUi32kDieU7b1fiNbwoA6NergkWRfBsVdUuDnQWj
         GTFQgSLWywHkuzuIOK7CGO87cH3U+UqufYoZ4tG+7mN9CLTSALjo6FSZh7VeEIdA23Fv
         4k6J8S/fcJal+vTZtc+LDSiviOq7zYzYDKXI4y4EMyP1tmjEfT7Die0HVdevwJM0r4+8
         GRJNubK+eIK7KRoi/XH2nu1U/tqN3GLV/WPiQ/WDwQSHkhTXBaPU93QCfKwtyb/Tf/hn
         ONyCKIjzWs6X84YUpIaix6OxZ1x1G2Yc8sTDhnDC1WrBsGcWzvqENo/Yk5v/7hKcyFBD
         DqFQ==
X-Forwarded-Encrypted: i=1; AL+hErEkVZLdTNmKYUva1KCEKiHSKgYvoDf0RmTQjNTP4GtTtvshsOxLOi5StNIYmf/3PcuwOzmZ+A==@lists.infradead.org
X-Gm-Message-State: AB4q+uHafKT5uWnqhsTc/NzBJdVLLSHOYoVrBjyIHPr5zbgj5j6qViNX
	gCJmxQOhm53fcLQcNvSzmzJfRhE2+ozFrjdcqE/AlqItiPgJOx6rAuW1EmkhnJzE+vo=
X-Gm-Gg: AZFdTZfxjFJpYJMrt+c6PNnN7HUL31QCvMiwmv5IAHEJ1vdK0K3x3VxWToH4JsY8qit
	8yw5QjyFGhBs3vrpNbu0obbK1fWhYqJ6ldDj/bfRLUpbrh22sftE+KljOc0y7DFYVTiQW6kn4DC
	hj6x8DCzf+vjM76h34csocmEeuXX8bCF8p5xm2JG9GbplRttxXdzJ1rBEYtci8xNN4NACzUW32j
	mWvWaw31r8SX1HvGa7m9dET88QxOVosGE9juX5gjGCOwfSnrjPImoKeeteAwF94SCSQ/aHUnYOl
	Yroidiv7qEwnm3ii6IBz8ghBn+GSwklIIRn9rvxLKCCHUlT7iZyIx/3WRMcmLJ7z2ojbe1YO/Yk
	3timJMscz8koJ9muz7RgscfXRp3Jec/3pqkO4dJtg2S6a38JgP11W88UVLME7DhHK5MDsC3XVBl
	wFKhlC+6QmbXhnR9f2IVb1lKjrWOnZ0QXwNJ8xphpkGr+s1j0t0269Wcz4+jIvgGOPLPtLW2SdF
	v3XdMPRb2pGLTlFVHJtLJNgaTYTUGWsbSu+c6kXIkmGMfPRXm8XVv5t2c+G4YdOVk/4kKjSFYF6
	ILaR+J5/GetA4Nw73ebCruBYFA==
X-Received: by 2002:a17:90b:1646:b0:3b0:96b4:ceb7 with SMTP id 98e67ed59e1d1-3b8ba1c6699mr374632a91.8.1796939141353;
        Thu, 10 Dec 2026 13:45:41 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bea306c1sm43419a91.0.2026.12.10.13.45.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:45:40 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Yao Zi <me@ziyao.cc>
Cc: Han Gao <rabenda.cn@gmail.com>,
	Han Gao <gaohan@iscas.ac.cn>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	kexec@lists.infradead.org
Subject: Re: [PATCH 0/5] riscv: kexec: fix kexec_file with CMA-backed segments
In-Reply-To: <7hik10na8q.fsf@baylibre.com>
References: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
	<7ho6asnbpj.fsf@baylibre.com> <7hik10na8q.fsf@baylibre.com>
X-Rvlab-Draft: True
Date: Thu, 10 Dec 2026 13:45:40 -0800
Message-ID: <7hfqw4n723.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_134542_402986_5742D484 
X-CRM114-Status: UNSURE (   5.78  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Kevin Hilman <khilman@baylibre.com> writes:

[...]

> The slowness is unrelated to this series.
>
> Why the clang-built sha256 is so slow on the FU540 needs further
> investigation.

Found it: the purgatory stack is misaligned with clang, so on the U54
every 8-byte stack access traps to OpenSBI for emulation.  Fix posted
here:

https://lore.kernel.org/r/7hh5gkn74l.fsf@baylibre.com

With that applied, the clang-built purgatory on the HiFive Unleashed is
as fast as the GCC-built one.

Kevin

