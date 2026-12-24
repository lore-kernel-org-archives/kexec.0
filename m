Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A73EB606A31A
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 07:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q9tbl3+B;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C4Dvo0TY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o9cKDTRCZvjBGv073C4DGs1nAAby/o+ehzTdX46KEtI=; b=q9tbl3+B5/UAUr+uhHtHB46VQ/
	/aSzE/AxR90uEhkPjbQlauzK0L+qcxaj49NLdPNsuQtnotJVfYIIP76DQm5O8y/193sypbcUmP2TT
	zRijcPEWNOgHGnzsD9P9wUwN12j7v0nezNvMBml+Cg9OIVDoO9x3aFWuDNHxyhJVOXEik7/9tVNKG
	1CN4ED/KJsBKgCMaRG3gHz2WjAERtnjNiKF6WHu+blWn50NYX6Q8CpMBM45mYZvTM5tAp6Sh0hEJq
	6ZeM1EO6QfuFytMoSg01RaLYgIczrTFtYVNM0S2Jgf4GaAA/s2UkIg5Hhn34TcmelgdN49zThPti6
	A6evXO4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdPy-0000000EdkL-17CS;
	Thu, 24 Dec 2026 07:39:18 +0000
Received: from mail-dl1-x1233.google.com ([2607:f8b0:4864:20::1233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdPv-0000000Edk1-0qOa
	for kexec@lists.infradead.org;
	Thu, 24 Dec 2026 07:39:17 +0000
Received: by mail-dl1-x1233.google.com with SMTP id a92af1059eb24-1b265399b07so119060c88.0
        for <kexec@lists.infradead.org>; Wed, 23 Dec 2026 23:39:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798097954; cv=none;
        d=google.com; s=arc-20260327;
        b=iPGd/sw5BFIynDYjmcPb77dxwoue4FpYXFLaF2qJu+54DmFnbr5pzEn17Rl+GEEuH8
         vowTJUUgqXrGWgldFxYk5fNiZDUbUvmuRrDHc54eVFQ/Mj3OEQxXwbJi/LhgTZzThLrH
         XO8cd10I0AYJYRqYowpjUA18iw1Wdz9Z4hOHp0xjcldPtoUSC1nJ5nieEzFi9cDWmPAw
         L+2CXLzn03BUAygL8rSea0bTJ1KNL7Gu/YfGgLyghrl9moXMzgu4MaN8CYyCwREqAQ1A
         4j1q6YWChrK3Nt2IHTn+HR/yYRYb/0ObmZigHv7WOoUwn6MuZFEJ5/d+JsiGZb9RNGdP
         oz/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=o9cKDTRCZvjBGv073C4DGs1nAAby/o+ehzTdX46KEtI=;
        fh=+P3FKb/n24vWSOf34j70nftFUbvm7gljIqRRT0923Wc=;
        b=ldq635BiggqeWNSk+n478/u+GXXwoXpawNQBmSAUDYiSMSPTFYkDG8eb62oNkWMeJG
         MCQlw/o9aSviW4TVjQPg+VtOH71xmZgqJlk/7don2LvX3QABOuStESiX80k8XOw8fhk/
         vmg3ArCgi8JnfvyRxUU3rqYVwda4K3zww6vkqUYYW2W4zh3SzbsL8eDjr2bBYnz18kkg
         AXyDTTuiyUuOuw2qra295XdUeoN/a62YlXDwwCLU7Ng4oS0UjnWOM/gnrkIHs9SafXm9
         /fHbHVA5IZ8/H5tdpmXKzhMrI0FPr51AHGmMZGmaEogL8r4bd+JXyqZVZnJ+AVdq7lqe
         SaVQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097954; x=1798702754; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o9cKDTRCZvjBGv073C4DGs1nAAby/o+ehzTdX46KEtI=;
        b=C4Dvo0TYTH3Jl4wsl7DSPBePv73BTLAsJMI14bf6Q+0/hr5tYvsf7XunBgzmHx16EF
         oEajXnKMvCn/KS8gwmku2U0nhAHd/jIkcUko5/h1SsZnzjJU8tBgbN4Ok36wFT7IwwAM
         IGy//+o8iYBx7E3erhWwf2N4j+oVc+T8zGdRGtMT5GkJjnMaa/womP96iNifCpAJs8kU
         7AxtBfHs9eb7N+ZofEQDAfR1ipyASsptip0Lve1SuX1Tm8P7J4x1BuxondOVO9XC4LXN
         Hcfo1auy5D95cOHuwhPhW0w/Ucybb9YuRR54qNEUYpefjv/lmArTUKykyT0G1+z6m4IT
         OaVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097954; x=1798702754;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=o9cKDTRCZvjBGv073C4DGs1nAAby/o+ehzTdX46KEtI=;
        b=ggQgPY/v9G592XttgwVfBflDbIag9GmIL5KZB4kaq2aXQWnwoAYYyZrTLIoAs49Y9A
         +WyYG6EM7EsB8MYI8Eb6m7Ysqkz6IHnDofjsLkryzIyP7H/O6BAJv5pZqo3Rc87SpNZh
         CnaULEtIuOhK8Tdpc/DUxgZJ6XJHKKVOn+ryVbc41MWPMKoAniuugmSIEQPnDTFWkYkZ
         Ir6/M029jcQmGpN5cZz9ae69TsYlRg6Nm5EEpjRqDJSZwyuhHOZSK0BfSYOxRct7p9XX
         FwVk7RkuyTeulfjgcqdZJEI2GovWuckSreg6hLXblJCocAUgZ5iq3a7lirt9r/z9y/xk
         xNOw==
X-Forwarded-Encrypted: i=1; AL+hErHQV58Ox2q2SqIvXvL8DEW0ZTOpbMozs9/HRzSaWIWlHBcR72XsQBiwh0oFxi9pqMTib8cIVg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEytf0jf5b3yGj6AJpzlW5eybm4Zx6EwzK4ziYXxWHiDQ59Jlrw
	xYHfs3UmOOLh5fggVpFb/evulvXUHX0kw4gASS8C1ITESd7ncQJI5S6opDqJrth0ux5cUWMqOlE
	qqJ8q5etgz4qUiWNbNxcpOu69Gb/oQ2LZt85NWWBG3g==
X-Gm-Gg: AZFdTZf3ShUfPhmCjTlL8EjKeSeotDbiZpHXfeBwm++RevpR5wsfVPIWlX4zJH/W0wz
	e3YR4wO6uBDjEJM3jOVqmMKqx1/U8h7KN4ogCO7sRmHCBphhyytIxuP7ygirFWTovccpvJYCc1O
	MQlBm6WJ7Q+m7W1I+rKAMNH4bFWuJ1JuGEmnBfYguN9U86ZajvSYk60ou/S2tvg+n8tVw5y1M/g
	772SCHCl0V/qiQ0BWhYpzHHqMQ/sm/QBbXcaRgujNbikim9yWp7z0e+pX2yYPXutMVo/CAi/Yrf
	D8FVPMEE1PczcxbA61ZD/huPh1Cu3o/Yva1fykUL5xm4IFZ9sne/KHg6RhWxDed/FveYGyQ0krb
	7kDJ4RC5WCCLytuhCCmnZRHG4Hfbc6JWzp3a+q8L7rXLR8pqEaSg/Qse+Uw==
X-Received: by 2002:a05:7022:b185:20b0:1b7:721e:ec1d with SMTP id
 a92af1059eb24-1c9adca511amr10533335c88.0.1798097953809; Wed, 23 Dec 2026
 23:39:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219193734.15999-1-pohaotw@gmail.com> <aylHgRegiekkj-I2@kernel.org>
In-Reply-To: <aylHgRegiekkj-I2@kernel.org>
From: Po-Hao Su <pohaotw@gmail.com>
Date: Thu, 24 Dec 2026 15:38:36 +0800
X-Gm-Features: Aa3M54rqwAYJO-yCpZ9iWIZFFxMWhY_QwExT4S_oGa5a-GAB_EfLRnHTebN5CMY
Message-ID: <CAD5U=y_GeLmGxQc76aP0v_Uyd6FiBZZJSe+EUcjopbvwLTqrCw@mail.gmail.com>
Subject: Re: [PATCH] kho: use pr_warn() for non-fatal bootmem reservation failures
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_233915_242834_A7C52C80 
X-CRM114-Status: UNSURE (   5.61  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

> > This was seen on a 16 GiB laptop running a distribution kernel, where
>
> Was this Ubuntu 26.04?

Yes, Ubuntu 26.04.1 LTS (7.0.0-44-generic / 7.0.0-48-generic, with
CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT=y).

