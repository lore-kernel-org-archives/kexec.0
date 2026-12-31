Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C37F606A684
	for <kexec@archiver.kernel.org>; Thu, 31 Dec 2026 12:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J/PhgPZM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwbMDej2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=F7NRvI+wzosopmiZTxYRt/4ps3NX9vRzRTjaBOWQ+ag=; b=J/PhgPZM1F6Tym
	FSz9EO3lJJJVg/VKqAHiE78MY7+az+Rbnr3oMERFue72AgHmYHj2D7tO0c4vdfkZ69GTKcs4n7pYK
	epK9X1sRICtfK0AO4JSu0Xq87AUCCTj01iYCpDM/OodkEvswA4Jh8rskpZYnfx0MZTkeDewGb853V
	v69JfTNu9SExPXW6QSNzkVY68pzNsyO8ihUdNQJSdc4hkIlZUzwBg8YQkc2oFy0jW3TKM87pzw79H
	1FvuxMGiHIUkR+O4J4Zjv8zE9SVrqR74usW0PR5UNOLK6i5SzjXrNVYP+pFhCn/34wxnDkkqa5EHB
	MReYA3mgbSsp8CEA6V8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjF4W-000000004qE-2vKX;
	Thu, 31 Dec 2026 12:15:56 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjF4U-000000004pu-0tpG
	for kexec@lists.infradead.org;
	Thu, 31 Dec 2026 12:15:55 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so2340356f8f.3
        for <kexec@lists.infradead.org>; Thu, 31 Dec 2026 04:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798719352; x=1799324152; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F7NRvI+wzosopmiZTxYRt/4ps3NX9vRzRTjaBOWQ+ag=;
        b=jwbMDej2EHo08QKC/9Tfmn91AqpEi6KowpilX5dKiJbjz9Qg/MNxfO1LvASJeLa2cu
         P8AufXPtWSg81/gVY//wmxtlUfXL5VlF4F2eBrsvXNXc36lSNO83neS/6t589vBwS78T
         zlFKNLAI8esfWWuPzC5+f2c2l24TaTgVAba+fcNIZpF6uSVKjFMuhoHBpW3DttKll0jJ
         ylIH++EQ7YyqAf3z4an5UlwJhI8ft2zMBrcR8K7J/j3lSGbOQOwKSkIcsBnUkMpbj3eu
         2Al9yrWDEySBiLSSi0pdc7VF4GNWPcSJ1wWv6ePQJamErJOjhDo3qiF+fH9b3uTJAer1
         /aFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798719352; x=1799324152;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F7NRvI+wzosopmiZTxYRt/4ps3NX9vRzRTjaBOWQ+ag=;
        b=ObDBXIvvd/l7rBChYFxOeJxZET0vdhd+MChhtKQd0YQgdNDOGwe+yuCHyzAO0Ufv2f
         4DA7h8WdTb2pZqwpYfSRV4eDcf7hVcSC0Xi8HvAG3MFHYwfdcFntTo42NRSPoBGKWk+W
         ns7ZD7VwQPkvk8j3QzvqdMa+obuxT3zGX+64xttpxWLSZdFG64i03XExkRYLMBI/gTHy
         NUgVdGcM/yTY8sHusrA0qzJj4QnsORGGxdnPW97/dpSYa1apKM0ZjD6FFtTOf89BikJh
         sCWMLnw6zOp1SaXAOt5SazyBarJAIfiGgDgxOyqI7qIxTTJXTNAgrmPxMJa7Qbhm841M
         5t+g==
X-Forwarded-Encrypted: i=1; AL+hErFD4L5ah3oUHEYGULh2JohuXPaRdcxBYOlrsm2rjiBEsQynA1jWwN9ClLmn6+2kCe3VMj4zSw==@lists.infradead.org
X-Gm-Message-State: AB4q+uF1l8KCredFPotDQv3s0N1ApvAx+FJnfCNdYl2q/dxbMae4b2GG
	G4evTVlwMMPy4QSwGFJGcec4hHZUgj1ZODMBQOGl5UNIlSlX16dr9r82
X-Gm-Gg: AZFdTZc3Z9oDtnoNZdqkN7D+OXiBnuijYyotOwUpbw3g1nVw+P4kr7fzv6cotfihImV
	WpBcrt71hOwDVLVFyeaJqapHeGY2caIoS0OBvwkJPRSq4jXHeYQW+qCEVIHe9d/nh9Y7Ii+fwpc
	WMp2Ly4WbFmLcySYQ68cpZm2mOjw7l+akDIA92mY4nlErJdJa8QqOoZD1WfHd9xwemBv3Aaov2a
	9MHAcwGhf4Jqql6P2cqgVnR778Rh1/av5EaaLY+0R84Lwg3UzN+qLcQDf3LX27Ke5NkHlhoQxcl
	qZ7hjkgPwq2yOkKsqforNKXOtWGycDdsFkgA0H0tH3YUdzSeVmY/+P5Y4LrMpUiemsMZQdRMZ5B
	BRhgo3JjV3Um+3FSTBqJvancP6BvwDkfVEBTNoQdWh1H3MQuR19Fn8daLT0nsLfQCsIX0xXem8l
	H0xYyG+xxzFR90EijqqNf3GhehtQ2KRJmnjz+EUDRgEwxaaEydC0iTVdyfXFLL262RlkLk15JY8
	3J2539yIa3Fpa3ig3xc2Igz1Fvvgt9+H3naEEZPIfdtFEvhwTIpBTzSPI6C1qy4KFkhkN5NCg7D
	FnmRLtgjuUuh/DzTyDXNxFqGbdper+wkj/jYO+YmATaj5Vrxp7OmVVhzpIB8JGMDS7287snou7d
	LzYE1rl1LCns=
X-Received: by 2002:a5d:588d:0:b0:4ee:1de7:eb66 with SMTP id ffacd0b85a97d-4f1729534edmr12782841f8f.27.1798719351719;
        Thu, 31 Dec 2026 04:15:51 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm56857192f8f.10.2026.12.31.04.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:15:51 -0800 (PST)
Date: Thu, 31 Dec 2026 12:15:50 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org,
 robh@kernel.org, rppt@kernel.org, saravanak@kernel.org,
 devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 liveupdate@lists.linux.dev
Subject: Re: [PATCH v2 0/3] kho: fix FDT property access and stale handover
 data
Message-ID: <20261231121550.357f8641@pumpkin>
In-Reply-To: <20261230185325.3308678-1-tatashin@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_041554_275072_C98A3C23 
X-CRM114-Status: UNSURE (   9.81  )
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
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 13:53:22 -0500
Pasha Tatashin <tatashin@kernel.org> wrote:

> A couple more fixes from working on kho-ro series...
> 
> FDT properties need only be four-byte aligned. With
> CONFIG_UBSAN_ALIGNMENT=y, a regular kexec exposed misaligned 64-bit
> loads in kho_retrieve_subtree(). With reserve_mem=, the same problem
> showed up in memblock. The first two patches use get_unaligned() for
> these reads.

Can you use a type that has 4-byte alignment for the relevant pointers?

This generates two 32bit loads on sparc64.

typedef long l4 __attribute__((aligned(4)));
long a(void *p)
{
    l4 *lp = p;
    return *lp;
}

David

