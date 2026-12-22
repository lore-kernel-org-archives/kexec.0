Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8ACD606A31A
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 07:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iFjHrcbg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wfp4qt5r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R/Qf6mL8vxZ9oN1hZtaJf28flPschXQxvK4pylfgVcw=; b=iFjHrcbgTGwgz9
	t4ML8FoVAAb0zjcKaML3mW0scwSrPo2ogC98/UZYo2fEG5hj5R0MSQYHqL75bcknxNAquuVAnpV2/
	sF+76WnwougSHi3dtZzPr1cbRPcpa8sL7Y2L++6QyEuTvcwcMOhYi6ExWETuRYpP7n5rmP/3Xllh2
	4IXoro4S5SbKZDHwKJkdr7LBEGwjkFF3yyh+Q28oAM2Oiajtn395kMxmtCHTlSql2MLLV2Cf5e36c
	9qgqY3eIY1d2ml5mtAbyqZJxEmNn2UstqqhT0VwGcMiIRqa1RBaluqxIDzk1gWaKzBGZcVDfJ6vj+
	tZXqwNknOcU6ck3evxEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfu1l-00000009s7F-3PzE;
	Tue, 22 Dec 2026 07:11:17 +0000
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfu1i-00000009s6Y-1ILQ
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 07:11:15 +0000
Received: by mail-dl1-x122d.google.com with SMTP id a92af1059eb24-15ea896ddc8so655257c88.0
        for <kexec@lists.infradead.org>; Mon, 21 Dec 2026 23:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797923473; x=1798528273; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R/Qf6mL8vxZ9oN1hZtaJf28flPschXQxvK4pylfgVcw=;
        b=Wfp4qt5rxa7Lwt7mvIlw/kJlXITmF9aObB2x2O/Yf635zW2DRBsEvo4BWxfl+4+SB2
         3ltaqAxB7sh/eiEIvOHy2Aukug67WM5Bc14xjZPbVoMjm713ocJqkUSiObvNfYGUtCfW
         +Btu8D2Ms9zL+1R64ol37fbAsIUJ6I/ErOmbVYBU3M0ScBZLU4bw8IaPNMrCkHiDtIm0
         y4uaVSxa7VrgeYhH5D2hRnaGXNqL9Bx+7Mh7I4p0Nb4imeEmwhEEhZDla/3HP8tJQtMa
         zeQHA6B3aSB4lK2dbA4EOsamrLf33I6esKAcJsLv3hUJ+2EDl7B8BJoi5rWaAyd8xdEQ
         UD3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923473; x=1798528273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R/Qf6mL8vxZ9oN1hZtaJf28flPschXQxvK4pylfgVcw=;
        b=E8D8Iur4JEU2Y2z6zNhkILm4E7NcGfJirZ95Gg8GZofKknBmGw3n+8OtngJxfFxZkJ
         kmiP6ep8RB5VCQvwKgIUPmR/mtNgyudcsogUzNUB7gArPGJZjnoDWmdVQeQ0Yy8wOwvq
         FsqGoDidpiXERP6fp6ThlLz+dlOKm19ria8ecPRCeTHuPiuEb24gkf25qExN342tuqFA
         H+zT2tkmDEKoLIlaP0bdz23jZx8OQ65BCD2JI4bGOsWB11jKopl8wZA1vB7LpaKenV6Q
         YwgeV4PQ5jxmL82oAN3bEWQ6pTD8NJ9Jxm1yYyeeEJi1pJSfZODdw47YTiPEs9ugHNW3
         k8Cw==
X-Forwarded-Encrypted: i=1; AL+hErFncLfnFYaXoO09znWRQYVN8ulhHSN2o5xisAQQ4qBm+pgPzCRlxKRySJTZAEeJZKRJIfKc7g==@lists.infradead.org
X-Gm-Message-State: AB4q+uEJo4Wz6A+pvQ5hGDNjOMXKJKDoZZwrSspvUfHkh3ebhLBb9QZW
	bCa4Vcm6zTpEAvrOCXoJ82mV9grq2ui3bN4/EgRR/I4W8uf/4m6jxSS8
X-Gm-Gg: AZFdTZdy4/7aD3re5dYkzUR6pQJ8aL5ljG2JFrBEohGbl9P6lpNl2svEINPEN7NssU1
	YoYmKuodUfO7RVfaGgmv+LNuT6cVSEwf5JJaEJFqzs6jEBUpLZWH0S6MXAIh4qotkBaR/DilI1C
	EzKCyRExKVno8Okn1wW2qXPheZJENoJUkVDcnt2hoL/Yn3zrZdCi1i1NfMqxXn6FRpnbeTZL0Z0
	lbLK3tm0Wp+0W1gYemVvJBXb5dH+YiyZhwtqSqhRFIK2/K/Qu2C+BZs5Pj8gDXkw/49B2eeylmh
	/gB1GgxV065w2eiFGSiekplvazD/U8lCawHGi2U0scFBhiF144vgnU6B0mCM5/F1WZ/Hndt1GRb
	TYpDo5ElmUUGCYrkTzMPJCm9wIquD/UFZBcFetrKdAt4Q+M+yAGQHWNkCNsYYYKsrCfEhU0+Sux
	4lINM7NBxP976F6m/DDF60W7uqglZ3XnGGFUjArQ608z64IvSClkTlC7afFyhdWhFwVSBKgl66K
	e3PNBRdkQEbVue6FdS7v1OkRHPWAjjv7Xgxi0mOk97mw4LcciEMCArxeLE3cpBe2VPw5UeXlHo5
	tRt6fkl1tWmOCQTtLZnXqIbE46+Z2VuNH86o1CaHK/0sh2yq7gnbmon0jMOQVuQITpEnHfk5LIt
	r7i58Cv+/3zIrZIxQOwOuRiShEbEg+pVY3Yej2Df4sUq3xtBWmesZe7U2Xi3gEttRpmUSGjjP
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-38b182a901cmr1628175eec.15.1797923472985;
        Mon, 21 Dec 2026 23:11:12 -0800 (PST)
Received: from Developer ([102.70.111.57])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm36000863c88.11.2026.12.21.23.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:11:12 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	Chen Pei <cp0613@linux.alibaba.com>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property name
Date: Tue, 22 Dec 2026 09:10:54 +0200
Message-ID: <20261222071055.597-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <ayesLWYsZz_OB3H1@kernel.org>
References: <20261216102159.1434-1-kazuruuni@gmail.com> <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com> <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com> <ayesLWYsZz_OB3H1@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_231114_353124_1153B28C 
X-CRM114-Status: UNSURE (   9.65  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

On Sun, Dec 20, 2026 at 12:21:33PM +0200, Mike Rapoport wrote:
> Please don't top-post on the Linux kernel mailing lists.

Sorry about that.

> https://lore.kernel.org/kexec/20260811162642.3504565-1-pratyush@kernel.org/

Thanks.

> The renaming series should have bumped compatibility string, that's the
> only fix required.

Agreed that the string should change. One thing on arm64: the
compatible check is in kho_populate(), and early_init_dt_check_kho()
returns before calling it when linux,kho-bootmem is missing. So with
"kho-v5", an update from v7.3 on arm64 would still drop the handover
with no message. On x86 the receiver would print "incompatible with
'kho-v5'".

Would a two-patch v2 be acceptable: bump KHO_FDT_COMPATIBLE to "kho-v5",
and add a pr_warn() in early_init_dt_check_kho() when linux,kho-fdt is
present without linux,kho-bootmem?

Thanks,
Seke

